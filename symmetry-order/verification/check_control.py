"""Check the controller and clock supplement.

Use --lean to elaborate all 16 supplement files, check every named
axiom report and replay the complete project without project declarations
in the base environment. Ordinary execution checks source inventories
and exact finite examples. Python never certifies an infinite limit.
"""

from __future__ import annotations

import argparse
import contextlib
from dataclasses import replace
import io
from pathlib import Path
import tempfile

import check_channel as base
import check_limit as spatial
import check_propagation as reach
from check_channel import (
    HERE, FORMAL, PROJECT, ProofPlan, check_axioms, digest, inventory,
    lean_call, paths, require, routes, term_graph,
)
from control_cases import calculations

NS = PROJECT + "Controller."
ARCHIVE = (base.CHANNEL, spatial.LIMIT, reach.PLAN)
SOURCES = """Controller Reach ClockChain ClockGravity QuantumRecord ClockBranch
ClockAxes CausalClock OpticalChain Capture MatchedDrive Throat UniformTube""".split()

# A complete public theorem inventory, recorded separately from dependencies.
FILES = {
    "Controller": (46, "db7880334017d4f86a5968fff1654750b75f76abd38c4fc661e49137987e64f8"),
    "Reach": (53, "68cd7319d17b52d8479223d07fb84f0e4acee1793d19eeb7b27c579310edb4b8"),
    "ClockChain": (34, "3cc78cba901ae77c1f6c6daa43070f95768de0c5d1509294f5152445f713eb43"),
    "ClockGravity": (37, "ec9d0a89ea342cbc2062c80bc5b600a02c5fbf967e2439ac6a1e2754ac471082"),
    "QuantumRecord": (60, "7622fb2dc834e7aff69a885eba7f36b9710cd90b3560973019716178bf59feb0"),
    "ClockBranch": (74, "9493149d010b26768afe736cf1f7866f4e04afd820fd7179606ddc195bbab56f"),
    "ClockAxes": (64, "4619f9b7b013cf6c34a31a44df2855a3ab16ae41d5622696d1417b9f017d075c"),
    "CausalClock": (62, "0c5a6fef76e24f2ef7078a35c8e889b95e4e0eb1f444342bc44cf1ccc9d59f95"),
    "OpticalChain": (16, "21618c3876911001289e08d0d8154bf7a31e4e81a97902331f8ab9e43dacff67"),
    "Capture": (25, "8d946934f2d00ff17e3a19ac4173d1f10a23ea0323fdb1fe13e0fdd3a831e076"),
    "MatchedDrive": (41, "aab518365f8ee59a8ee16495ce93b05656c049d40d9c39f7b2ab23da24bc05e8"),
    "Throat": (65, "4e44490b6e8edec723f6fea470d03cea803c6c00920e7c9e98a43b19007f32b8"),
    "UniformTube": (18, "a2849a1c90473172df40186aef9d05e1aaddb1633ee6872305a19d14298829b1"),
}

# The list includes every maximal named result as well as the critical
# intermediate steps selected below. Dependency discovery follows kernel
# terms, including types and generated declarations.
ROOTS = """
Source.positive Source.cancellation Bench.gains Contact.velocity Contact.read_pulse Ticks.nn
ArrayLab.outer ArrayLab.compact Windows.past Windows.predict Windows.simultaneous
Windows.interchange Line.recover Line.error Line.decode Profile.gradient Observer.survey
Line.loss Rail.criterion Rail.constant Rail.paired Rail.short Rail.unbounded Circuit.noise
Circuit.Cosmos.law Circuit.Cosmos.transfer Circuit.Cosmos.work Circuit.calibration
Circuit.Cosmos.experiment Tag.Run.history Tag.Reading.iff_transfer Tag.Lab.law
Tag.Sphere.bound Tag.Sphere.forecast Tag.Sphere.transfer Fork.Direction.sign
Fork.Direction.advances Fork.obstruction Fork.concrete Fork.Direction.active
Fork.Direction.match_field Fork.Direction.rate Fork.Direction.run_cost Fork.Direction.changes
Fork.rough Tag.Sphere.history Tag.Sphere.same_time Fork.Direction.bounded
Fork.obstruction_at_rest Fork.rigid Rulers.Rule.recover Rulers.Rule.virtual
Rulers.Periods.einstein Rulers.Periods.periods Rulers.Periods.forecast Rulers.Periods.powered
Rulers.Periods.no_rest Rulers.Periods.velocity_bound Rulers.Periods.history
Rulers.Launch.Data.ticking Rulers.Launch.unequal Rulers.Periods.separate Rulers.Survey.total
Rulers.Survey.static Rulers.Survey.scan Rulers.Survey.finite Rulers.Boundary.cylinder_test
Rulers.Boundary.torus_test Line.necessary Chart.full_gate Chart.history Cone.Relay.barrier
Cone.Relay.precise Cone.Relay.joint Cone.Relay.folded Cone.Relay.price Cone.Relay.loss
Rail.Optical.criterion Rail.Optical.example_run Cone.Signals.strength
Cone.Signals.conservation Cone.Recorder.calibration Cone.Recorder.round
Cone.Recorder.directional Cone.Recorder.static Matched.match_driver Matched.matched
Matched.reaction Throat.escapes Throat.lapse Throat.exact_gap Throat.enclosed
Throat.cell_average Throat.line Throat.warning Throat.peak Throat.outside Throat.evolution
Throat.join Throat.actual_schedule Throat.finite_clock Throat.optical_escape
Throat.obstruction Throat.Plain.all_units Throat.Plain.comparison
""".split()


def local(s):
    return ["Controller." + x for x in s.split()]


# These are required transitive ancestors, with no mandated intermediate
# numbering. The complete list of named internal pairs is hashed as well.
CHAINS = {
    "Contact.velocity": "Contact.local_bound Source.reserve mix_bound",
    "Contact.read_pulse": "Contact.reduction branches",
    "ArrayLab.compact": "ArrayLab.finite_field Contact.velocity Ticks.resolution",
    "Observer.survey": "Windows.history Line.budget Contact.velocity",
    "Line.loss": "Line.test Wire.screen Wire.reverse_barrier Source.reserve",
    "Rail.criterion": "Rail.Exchanges.terminal Windows.history Line.finite_time",
    "Rail.unbounded": "Rail.full Rail.high",
    "Circuit.Cosmos.experiment": "Circuit.Cosmos.forecast",
    "Tag.Run.history": "Tag.Run.overlap",
    "Tag.Reading.iff_transfer": "Tag.Plate.infer_mean Tag.value Tag.upper Tag.exact_gain",
    "Tag.Sphere.forecast": "Tag.Lab.gain Tag.Run.overlap Tag.Plate.recover Tag.Sphere.calibrate",
    "Tag.Sphere.history": "Tag.Sphere.geometry Tag.Sphere.reduce Tag.Lab.gain",
    "Fork.obstruction": "Fork.split",
    "Fork.Direction.match_field": "Fork.Direction.tensor Fork.Direction.normal Fork.Direction.pressure",
    "Fork.obstruction_at_rest": "Tag.Sphere.geometry Fork.Direction.spatial",
    "Rulers.Periods.forecast": "Rulers.Periods.physical Tag.Lab.gain Tag.Plate.recover",
    "Rulers.Periods.history": "Rulers.Periods.paths Rulers.Periods.unique",
    "Rulers.Launch.unequal": "Rulers.Launch.solve Rulers.Launch.power Rulers.Periods.power",
    "Rulers.Survey.total": "Rulers.Survey.signal Rulers.Survey.source Rulers.Survey.local_value",
    "Cone.Relay.price": "Chart.minimum Chart.preimage Chart.single Cone.Relay.forced Cone.time",
    "Cone.Relay.joint": "Cone.Relay.equality Cone.rev Cone.back Chart.finite",
    "Cone.Relay.loss": "Profile.growth Profile.estimate Cone.Relay.accumulation",
    "Rail.Optical.criterion": "Rail.Exchanges.terminal Rail.Optical.area Cone.Relay.history Cone.Relay.long Windows.history",
    "Rail.Optical.example_run": "Rail.Optical.area Rail.Optical.equal_source Rail.erased",
    "Cone.Signals.strength": "Cone.EndChart.extreme Cone.EndChart.incoming Cone.Experiment.sample "
        "Cone.EndChart.projected Cone.Relay.equality Chart.local_bound Source.reserve",
    "Cone.Signals.conservation": "Cone.Relay.history Cone.Relay.reverse Cone.Relay.stay Cone.back "
        "Cone.EndChart.projected Cone.EndChart.extreme Chart.finite Source.reserve",
    "Cone.Recorder.round": "Cone.Signals.conservation Tag.Lab.gain Tag.Sphere.forecast",
    "Cone.Recorder.directional": "Cone.Signals.conservation Rulers.Periods.forecast",
    "Cone.Recorder.static": "Cone.Signals.conservation Cone.Recorder.fixed_label "
        "Rulers.Survey.total Tag.Lab.gain Tag.Plate.persistent",
    "Matched.match_driver": "Matched.trials Matched.joint",
    "Matched.matched": "Matched.differential Matched.derivative Matched.joint",
    "Throat.actual_schedule": "Matched.match_driver Matched.matched Throat.all_cells "
        "Source.principal Throat.occupation Throat.tensor",
    "Throat.obstruction": "Throat.open_end Throat.terminal Throat.approaches Throat.all_times Rail.erased",
    "Throat.optical_escape": "Throat.gate Throat.effective Throat.flight Cone.Relay.loss",
    "Throat.Plain.comparison": "Throat.Plain.captured Throat.Plain.continuous_limit "
        "Throat.Plain.finite_end Cone.Signals.conservation Throat.gate Throat.approaches",
}

NEED = {
    "Observer.survey": spatial.READOUT,
    "Tag.Sphere.history": ["Reaction.Flow.isolated", "Reaction.Flow.steady"],
    "Tag.Sphere.forecast": ["Intrinsic.Homogeneous.identity", "Intrinsic.friedmann",
                            "Prediction.Trial.universal", "Intrinsic.Exchange.risk"],
    "Rulers.Periods.history": ["Reaction.Cell.history", "Reaction.Flow.isolated"],
    "Rulers.Launch.unequal": ["Reaction.Cell.energyD", "Reaction.Cell.constraintD",
                              "Reaction.Cell.device_work", "Reaction.Flow.solve"],
    "Rulers.Boundary.torus_test": ["Intrinsic.Spherical.flat", "Intrinsic.zero"],
    "Rulers.Boundary.cylinder_test": ["Intrinsic.Spherical.field", "Intrinsic.Spherical.divergent"],
    "Fork.Direction.match_field": ["Directional.Berger.tensor", "Reaction.Spectrum.tensor_value"],
    "Cone.Signals.conservation": reach.IDENTIFY + ["SpatialLimit.dense_extension", "Propagation.recovery"],
    "Cone.Recorder.round": ["Reaction.Joint.formulas", "ClosedChannel.value"],
    "Cone.Recorder.directional": ["Reaction.Cell.proper", "Reaction.Cell.directional"],
    "Cone.Recorder.static": ["Intrinsic.Rulers.rigid", "Reaction.Joint.formulas"],
    "Rail.Optical.example_run": ["SpatialLimit.Shift.same", "SpatialLimit.Shift.initial"],
    "Rulers.Survey.finite": ["Intrinsic.Tails.iff_finite"],
    "Rulers.Survey.scan": ["Intrinsic.scan"],
    "Throat.actual_schedule": ["Intrinsic.Spherical.Jet.tensor"],
    "Throat.obstruction": ["Rate.Tomography.invisible", "SpatialLimit.Shift.initial"],
    "Throat.Plain.all_units": ["Intrinsic.Spherical.field"],
}

# Negative dependency tests. Nothing here interprets a name as
# a physical principle. The scope is the recorded proof graph.
NO_TARGET = reach.NO_MASS + local("""
    Tag.Sphere.energy Tag.Sphere.forecast Tag.Sphere.rigid Rulers.Periods.total
    Rulers.Periods.forecast Rulers.Survey.reading Rulers.Survey.static
    Cone.Recorder.round Cone.Recorder.directional Cone.Recorder.static""")
NO_HISTORY = list(dict.fromkeys(reach.NO_SOLUTION + NO_TARGET + local("""
    Windows.history Cone.Relay.history Cone.Relay.separates Cone.Relay.blocked
    Tag.Lab.gain Tag.Sphere.history Rulers.Periods.history Cone.Signals.conservation""")))
NO_RATE = NO_HISTORY + local("""
    Contact.local_bound Chart.local_bound Profile.delay Profile.modest Chart.profile
    Cone.Signals.strength Wire.charged""")
NO_CAP = NO_TARGET + local("Profile.modest Profile.linear Profile.growth Chart.consequence")
NO_SYMMETRY = NO_TARGET + local("Tag.Sphere.regular Tag.Sphere.history Rulers.Survey.stationary")
# A relay tests a specified finite local gate. Its defining data
# may include the finite gate inverse, independently of all claims
# about the infinite product of those gates.
LOCAL_GATE = {"SpatialLimit.Local.gate", "ClosedChannel.Exposure.Record.bijective"}
NO_LIMIT_RESULT = [q for q in NO_HISTORY if q not in LOCAL_GATE] + [
    "SpatialLimit.Approx.inverse", "Propagation.recovery",
]
EXCLUDE = {
    **{key: NO_LIMIT_RESULT for key in ("Cone.Relay", "Cone.Signals", "Cone.Recorder")},
    **{key: NO_RATE for key in (
        "Source", "Source.wired", "Contact", "Contact.pulse", "Source.reserve",
        "Cone.EndChart.capture", "Cone.Experiment", "Cone.Experiment.isolated",
        "Tag.Driver", "Tag.Run", "Tag.Plate.marked", "Tag.Lab", "Matched.circuit",
    )},
    **{key: NO_HISTORY for key in (
        "ArrayLab", "Line", "Chart",
        "Rulers.Periods", "Tag.Sphere", "Rulers.Survey", "Rulers.Survey.atRest",
    )},
    "Cone.Signals.strength": NO_CAP + local("Cone.Signals.conservation"),
    "Cone.Signals.conservation": NO_CAP + local("Rail.criterion Rail.Optical.criterion"),
    "Tag.Run.overlap": NO_SYMMETRY,
    "Tag.Lab.gain": NO_SYMMETRY,
    "Tag.Plate.infer_mean": NO_SYMMETRY,
    "Tag.Reading.iff_transfer": NO_SYMMETRY,
    "Tag.Sphere.reduce": NO_TARGET,
    "Rulers.Periods.physical": NO_TARGET,
    "Rulers.Survey.source": NO_TARGET,
    "Cone.Recorder.fixed_label": local("Cone.Signals.conservation Rulers.Survey.static Rulers.Survey.total"),
    "Cone.Recorder.static": local("Rulers.Survey.static Tag.Sphere.rigid"),
    "Cone.Recorder.round": local("Tag.Sphere.rigid"),
    "Throat.tensor": NO_HISTORY,
    "Throat.actual_schedule": NO_TARGET + local("Throat.obstruction Rail.erased"),
    "Throat.terminal": NO_TARGET + local("Throat.obstruction Rail.erased"),
    "Throat.Plain.captured": NO_HISTORY,
}


PROJECT_COUNTS = {
    **reach.PLAN.expected,
    ("Controller", "def"): 137, ("Controller", "thm"): 120,
    ("Reach", "def"): 92, ("Reach", "thm"): 118,
    ("ClockChain", "def"): 42, ("ClockChain", "thm"): 110,
    ("ClockGravity", "def"): 27, ("ClockGravity", "thm"): 72,
    ("QuantumRecord", "def"): 108, ("QuantumRecord", "thm"): 127,
    ("ClockBranch", "def"): 89, ("ClockBranch", "thm"): 164,
    ("ClockAxes", "def"): 121, ("ClockAxes", "thm"): 161,
    ("CausalClock", "def"): 51, ("CausalClock", "thm"): 110,
    ("OpticalChain", "def"): 15, ("OpticalChain", "thm"): 52,
    ("Capture", "def"): 82, ("Capture", "thm"): 65,
    ("MatchedDrive", "def"): 25, ("MatchedDrive", "thm"): 62,
    ("Throat", "def"): 39, ("Throat", "thm"): 133,
    ("UniformTube", "def"): 16, ("UniformTube", "thm"): 55,
}
PLAN = ProofPlan(
    HERE / "Controller.lean", NS, "control", 773, PROJECT_COUNTS, 595,
    "3e085e91594db46ea2b7b886c89b62077e0b0ad14a930ac321cecf6466a7348d", ROOTS, NEED, EXCLUDE, 3855,
    "3578a5209634607248b7549d9fc385a0307c83c2a70c4351cd834a0a6201b77b",
)


def sources():
    """A name cannot migrate between modules or lose its axiom request."""
    require(list(FILES) == SOURCES, "Unexpected file order")
    out = {}
    for module, (number, stamp) in FILES.items():
        plan = replace(PLAN, source=HERE / (module + ".lean"),
                       named=number, fingerprint=stamp)
        out[module] = inventory(plan)
    names = [name for part in out.values() for name in part]
    require(len(names) == len(set(names)) == PLAN.named and
            digest(names) == PLAN.fingerprint, "Public inventory changed")
    print(f"Checked {len(names)} named theorems in {len(out)} controller modules.")
    return out


def inspect(parts, graph, owners):
    for owner, names in parts.items():
        for name in names:
            require(owners.get(name) == (owner, "thm"), "Wrong module for " + name)
    kinds = {n: ("control" if group in parts else group, k)
             for n, (group, k) in owners.items()}
    for plan in ARCHIVE:
        with contextlib.redirect_stdout(io.StringIO()):
            paths(inventory(plan), graph, owners, plan)
        print("Confirmed archived paths and exclusions from", plan.source.name)
    names = [key for part in parts.values() for key in part]
    require(set(NEED) | set(CHAINS) <= set(ROOTS), "Critical root omitted")
    check_steps(graph, kinds)
    paths(names, graph, kinds, PLAN)


def check_steps(graph, kinds):
    n = 0
    for start, steps in CHAINS.items():
        seen = routes(graph, NS + start)
        for key in steps.split():
            require(NS + key in seen and kinds[NS + key] == ("control", "thm"),
                    "Critical link missing at " + start + " -> " + key)
            n += 1
    print(f"Verified {n} specified internal links from {len(CHAINS)} critical results.")


def controls(parts, graph, owners, report):
    """Modify test copies only. Distinguish a wrong reason for rejection."""
    def rejects(call, expected):
        with contextlib.redirect_stdout(io.StringIO()):
            try:
                call()
            except ValueError as e:
                require(expected in str(e), f"Unexpected rejection {e}")
                return
            raise ValueError(f"Missed negative control for {expected}")

    wrong = dict(owners)
    wrong[NS + "Tag.Run.history"] = ("ClockBranch", "thm")
    rejects(lambda: inspect(parts, graph, wrong), "Wrong module")
    rejects(lambda: check_axioms(parts["Controller"], report.replace("propext", "sorryAx", 1)),
            "Axiom report")
    for start in ("Cone.Signals.strength", "Cone.Signals.conservation",
                  "Cone.Recorder.static", "Cone.Recorder.directional",
                  "Throat.actual_schedule", "Throat.Plain.comparison"):
        broken = dict(graph)
        broken[NS + start] = []
        rejects(lambda: inspect(parts, broken, owners), "Critical link missing")
    # A seed definition is given a spurious dependency on a desired
    # result. Test exclusions in isolation, before fingerprint checks.
    for start, end in (
        ("Contact", "Contact.local_bound"),
        ("Cone.EndChart.capture", "Profile.delay"),
        ("Cone.Experiment.isolated", "Cone.Signals.conservation"),
        ("Cone.Signals", "Cone.Relay.separates"),
        ("Tag.Driver", "Tag.Lab.gain"),
        ("Rulers.Periods", "Rulers.Periods.total"),
        ("Rulers.Survey", "Rulers.Survey.static"),
        ("Throat.actual_schedule", "Throat.obstruction"),
    ):
        bad = dict(graph)
        bad[NS + start] = graph[NS + start] + [NS + end]
        focused = replace(PLAN, roots=[], dependencies={}, exclusions={start: EXCLUDE[start]},
                          local_count=0, paths_digest=digest([]))
        rejects(lambda: paths([], bad, owners, focused), "Invalid exclusion")
    print("Rejected all 16 alterations (one owner, one extra axiom, "
          "six broken paths and eight forbidden dependencies).")


def verify(parts):
    require((FORMAL / ".lake/build/lib/lean/SymmetryOrder.olean").is_file(),
            "Build SymmetryOrder with Lake first.")
    prior = {p.source.stem: inventory(p) for p in ARCHIVE}
    with tempfile.TemporaryDirectory(prefix="symmetry-control-") as tmp:
        first = None
        for module, names in {**prior, **parts}.items():
            print("Compiling", module + ".lean", "with warnings as errors.", flush=True)
            out = lean_call("-R", "..", "-o", str(Path(tmp) / (module + ".olean")),
                            "../" + module + ".lean", folder=tmp)
            if module == "Controller":
                first = out
            if module in prior:
                with contextlib.redirect_stdout(io.StringIO()):
                    check_axioms(names, out)
                print("Verified", len(names), "prior axiom reports.")
            else:
                check_axioms(names, out)
        print("Replaying all local declarations over upstream modules.", flush=True)
        out = lean_call("--run", "../ControlAudit.lean", "--list", folder=tmp)
        graph, owners = term_graph(out, PLAN)
        inspect(parts, graph, owners)
        controls(parts, graph, owners, first)
    print("CONTROLLER VERIFICATION PASSED")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--lean", action="store_true", help="compile and replay the whole corpus")
    args = parser.parse_args()
    calculations()
    parts = sources()
    if args.lean:
        verify(parts)
    else:
        print("Source and finite checks only. Use --lean for proofs.")


if __name__ == "__main__":
    main()
