"""Check the finite-time propagation bound, regional gains and source comparison.

All polynomial and matrix tests use exact arithmetic. The only floating
calculations, labeled independently, compare the dyadic angles with a
direct time-ordered product at high precision. None of these finite
checks proves a statement about the infinite space. Use --lean for that.
"""

from __future__ import annotations

import argparse
from collections import Counter
import contextlib
import io
from pathlib import Path
import tempfile

import sympy as sp
from mpmath import mp

import check_channel as base
import check_limit as spatial
from check_channel import (
    HERE,
    FORMAL,
    PROJECT,
    ProofPlan,
    require,
    inventory,
    check_axioms,
    lean_call,
    term_graph,
    paths,
)


def exact():
    counts = Counter()

    def zero(part, values):
        vals = list(values) if isinstance(values, sp.MatrixBase) else [values]
        for r in vals:
            require(sp.expand(r) == 0, f"{part} failed: {r}")
        counts[part] += len(vals)

    # The common and difference scores are computed independently.
    C, L, d, z, x, u, r = sp.symbols("C L d z x u r", real=True)

    def single(t):
        return L * t - C * t * t / 2

    def price(t, b):
        return L * t - C * (t * t + d * b * b) / 2

    zero("rescaling", single((1 + d) * z) - (1 + d) * price(z, z))
    zero("rescaling", price(d * z, -z) - d * price(z, z))
    for size in range(1, 17):
        for k in range(1, 18):
            # Signal is read in a two-site subspace of equal populations.
            inside = int(size < k)
            h = sp.Rational(inside, 2)
            for d0 in (sp.S.Zero, sp.Rational(1, 5), sp.Rational(7, 2)):
                t = inside / (1 + d0)

                def two(a, b):
                    return inside * a - (a * a + d0 * b * b) / 2

                zero("common", two(t, t) - h / (1 + d0))
                zero("difference", two(d0 * t, -t) - d0 * h / (1 + d0))
                zero("sum", two(t, t) + two(d0 * t, -t) - h)

    for k in range(13):
        zero(
            "geometric increment",
            x * r ** (k + 1) + u * x * r**k - (u / r + 1) * x * r ** (k + 1),
        )
        for t in range(1, 12):
            zero(
                "finite tail",
                (1 - r) * sum(x * r ** (k + j) for j in range(t))
                - x * (r**k - r ** (k + t)),
            )
        zero(
            "dyadic clock",
            sum(sp.Rational(1, 2) ** (j + 1) for j in range(k))
            - (1 - sp.Rational(1, 2) ** k),
        )

    # Conjugate by exact local rotations instead of exponentiating numerically.
    # q=tan(theta/2) is rational. Here coefficients are in Q(i).
    for n in range(1, 7):
        dim = n + 3
        ident = sp.eye(dim)
        e = [ident[:, i] for i in range(dim)]
        S = [ident - (e[j] - e[j + 1]) * (e[j] - e[j + 1]).T for j in range(n)]
        U = []
        for j in range(n):
            q = sp.Rational(1, 2 ** (j + 2))
            a, b = (1 - q * q) / (1 + q * q), 2 * q / (1 + q * q)
            U.append(a * ident + sp.I * b * S[j])
            zero("unitarity", U[-1].H * U[-1] - ident)
            for m in range(j - 1):
                zero("disjoint bonds", U[-1] * U[m] - U[m] * U[-1])
        # Each layer is the product over its active, separated bonds.
        for parity in [0, 1]:

            def layer(p):
                h = ident
                for bond_i in range(parity, p, 2):
                    h = (U[bond_i] * h).expand()
                return h

            for m in range(n):
                edge = U[m] if m % 2 == parity else ident
                zero("extension", layer(m + 1) - edge * layer(m))
                zero("same layer", layer(m) * edge - edge * layer(m))
                for b in range(m):
                    other = ident
                    for bond_i in range(1 - parity, b, 2):
                        other = (U[bond_i] * other).expand()
                    zero("interior", edge * other - other * edge)

        V = ident
        for Uj in U:
            V = (Uj * V).expand()
        Z = ident - 2 * e[0] * e[0].T
        for w in (e[1] + e[0], e[1] - e[0]):
            y = (V * w).expand()
            zero("occupancy", (y.H * y)[0] - 2)
            zero("phase balance", (y.H * Z * y)[0])
            for a in (sp.Rational(2, 3), sp.Integer(1), sp.Integer(2)):
                T = (3 * ident + Z) / a**2
                rho = (y.H * T * y)[0] / 2
                zero("density", rho - 3 / a**2)
                zero("variance", (y.H * T * T * y)[0] / 2 - rho * rho - a**-4)
                zero("pressure", (y.H * (-T / 3) * y)[0] / 2 + a**-2)
                zero("round total", 2 * sp.pi**2 * a**3 * rho - 6 * sp.pi**2 * a)

        # A crossing amplitude and a return response, computed as matrices.
        for k in range(1, n + 1):
            W = V.H * (e[k] * e[k].T) * V
            zero("off diagonal", W[0, 1] - sp.conjugate(V[k, 0]) * V[k, 1])
            require(sp.expand(W[0, 1]) != 0, "Lost exact positive-distance tail")
            F = V.H * (ident - 2 * e[k] * e[k].T) * V
            E = e[0] * e[0].T
            zero("phase test", (E * F - F * E)[0, 1] + 2 * W[0, 1])

    return dict(counts)


def numerical():
    # Use independent complex matrix products and scalar recurrences.
    # The smallest off-diagonal element is far below machine precision.
    counts = Counter()
    with mp.workdps(95):

        def close(label, a, b):
            err = abs(a - b)
            if b == 0:
                require(err < mp.mpf("1e-80"), label + " absolute error")
            else:
                require(err < mp.mpf("1e-76") * abs(b), label + " relative error")
            counts[label] += 1

        n = 17
        eye = mp.eye(n + 1)
        U = mp.eye(n + 1)
        m0, m1 = mp.mpc(1), mp.mpc(0)
        support = []
        for j in range(n):
            t = mp.power(2, -j - 1)
            s = mp.j * mp.sin(t)
            c = mp.cos(t)
            B = mp.eye(n + 1)
            B[j, j], B[j + 1, j + 1] = 0, 0
            B[j, j + 1], B[j + 1, j] = 1, 1
            U = (c * eye + s * B) * U
            expected0 = c * m0
            expected1 = s if j == 0 else c * m1
            close("first amplitude", U[j, 0], expected0)
            close("second amplitude", U[j, 1], expected1)
            cross = mp.conj(expected0) * expected1
            P = mp.zeros(n + 1)
            P[j, j] = 1
            slot = U.H * P * U
            close("matrix element", slot[0, 1], cross)
            support.append(cross)
            for k in range(j):
                close("stabilized element", mp.conj(U[k, 0]) * U[k, 1], support[k])
            if j:
                require(abs(cross) > 0, "Vanished phase response")
                require(2 * abs(cross) < mp.power(2, 1 - j), "Tail bound")
            m0, m1 = s * m0, (c if j == 0 else s * m1)
        # Degree and position change without rescaling the gain.
        for mu in (-1, 1):
            v = mp.matrix([1, mu] + [0] * (n - 1)) / mp.sqrt(2)
            y = U * v
            close("population", abs(y[0]) ** 2, mp.mpf("0.5"))
            close("unit ray", mp.fdot(y, y, conjugate=True), mp.mpf(1))
    return dict(counts)


def calculations():
    for what, values, expected in (
        ("Exact scalar residuals", exact(), EXACT),
        ("Numerical comparisons at 95 digits", numerical(), NUM),
    ):
        print(what)
        for key, size in values.items():
            print(f"  {key}: {size}")
        require(values == expected, what + " inventory")
        print(f"Passed {len(values)} groups and {sum(values.values())} checks.")


EXACT = {
    "rescaling": 2,
    "common": 816,
    "difference": 816,
    "sum": 816,
    "geometric increment": 13,
    "finite tail": 143,
    "dyadic clock": 13,
    "unitarity": 1176,
    "extension": 2352,
    "same layer": 2352,
    "occupancy": 12,
    "phase balance": 12,
    "density": 36,
    "variance": 36,
    "pressure": 36,
    "round total": 36,
    "off diagonal": 21,
    "phase test": 21,
    "interior": 4564,
    "disjoint bonds": 1377,
}
NUM = {
    "first amplitude": 17,
    "second amplitude": 17,
    "matrix element": 17,
    "stabilized element": 136,
    "population": 2,
    "unit ray": 2,
}


NS = PROJECT + "Propagation."
ROOTS = """
Strip.empty Strip.reverse Strip.two_sides Mesh.past Mesh.exterior Mesh.distant
Mesh.predict Mesh.simultaneous Mesh.interchange Drive.radius Drive.history
Schedule.survey Chain.score Chain.lower Chain.obstruction
Chain.regional_gains Chain.different Chain.balance_first Chain.balance_later
Chain.comparison Wave.both
""".split()

PULSE = spatial.GATES + ["ClosedChannel.Pulse.finite"]
LIMIT_PROOF = ["SpatialLimit.Approx.inverse", "SpatialLimit.Approx.local_test"]
IDENTIFY = LIMIT_PROOF + base.OBSERVATION + ["ClosedChannel.value"]
NEED = {
    "Mesh.past": IDENTIFY,
    "Mesh.exterior": LIMIT_PROOF + ["SpatialLimit.Regions.upper"],
    "Mesh.distant": LIMIT_PROOF + ["SpatialLimit.response_bound"],
    "Mesh.predict": LIMIT_PROOF + ["SpatialLimit.Approx.mean_upper"],
    "Mesh.simultaneous": LIMIT_PROOF + ["SpatialLimit.dense_extension"],
    "Mesh.interchange": LIMIT_PROOF + ["SpatialLimit.dense_extension"],
    "Drive.radius": PULSE + LIMIT_PROOF,
    "Drive.history": PULSE + IDENTIFY,
    "Schedule.survey": PULSE + LIMIT_PROOF + spatial.READOUT,
    "Chain.score": ["SpatialLimit.Shift.returns"],
    "Chain.lower": ["SpatialLimit.Shift.phase_size"] + LIMIT_PROOF,
    "Chain.regional_gains": [
        "SpatialLimit.Shift.contrast",
        "SpatialLimit.Shift.returns",
        "SpatialLimit.Shift.representation",
        "SpatialLimit.Shift.outside",
    ]
    + PULSE,
    "Chain.comparison": PULSE
    + IDENTIFY
    + [
        "SpatialLimit.Shift.stress",
        "SpatialLimit.Shift.initial",
        "SpatialLimit.Source.moments",
        "SpatialLimit.Shift.terminal_gain",
    ],
    "Wave.both": PULSE
    + IDENTIFY
    + [
        "SpatialLimit.Shift.remote",
        "SpatialLimit.Shift.initial",
        "SpatialLimit.Shift.fixed",
        "SpatialLimit.Shift.stabilizes",
    ],
}

# Requirements and theorems checked independently of the specific
# shortest paths. In particular the input data cannot use the proposed
# tail estimates, limiting score law, energy definition or sweep.
NO_MASS = spatial.NO_READOUT + [
    "Propagation.Mesh.survey",
    "Propagation.Schedule.survey",
]
NO_GAIN = NO_MASS + [
    "Rate.Tomography.determines",
    "SpatialLimit.Approx.preserved",
    "ClosedChannel.gains",
    "ClosedChannel.value",
    "Propagation.Mesh.history",
    "Propagation.Drive.history",
]
NO_SPATIAL = NO_GAIN + [
    "SpatialLimit.Approx.gap",
    "SpatialLimit.Approx.covered",
    "SpatialLimit.Regions.isolated",
    "SpatialLimit.Regions.causal",
    "SpatialLimit.Regions.averaging",
    "SpatialLimit.Approx.criterion",
    "SpatialLimit.Protocol.bounded",
]
NO_SOLUTION = NO_SPATIAL + [
    "Propagation.Strip.decay",
    "Propagation.Strip.jump",
    "Propagation.Mesh.system",
    "Propagation.Mesh.reversible",
    "Propagation.Mesh.tails",
    "Propagation.Mesh.transport",
    "Propagation.Mesh.simultaneous",
    "SpatialLimit.Local.gate",
    "ClosedChannel.Exposure.Record.bijective",
]
NO_MODEL = NO_MASS + [
    "SpatialLimit.Shift.counterexample",
    "SpatialLimit.Shift.terminal_gain",
    "SpatialLimit.Shift.initial",
    "Propagation.Chain.restored",
]
EXCLUDE = {
    "Turn.read": NO_SOLUTION,
    "Turn.jump": NO_SOLUTION,
    "Strip": NO_SOLUTION,
    "tuned": NO_SOLUTION,
    "Drive": NO_SOLUTION,
    "Drive.resolves": NO_SOLUTION,
    "Schedule": NO_SOLUTION,
    "Strip.decay": NO_SPATIAL,
    "Mesh.reversible": NO_GAIN
    + ["SpatialLimit.Approx.criterion", "SpatialLimit.Regions.transfer"],
    "Mesh.tails": NO_GAIN,
    "Mesh.simultaneous": NO_GAIN,
    "Mesh.interchange": NO_GAIN,
    "Drive.radius": NO_GAIN,
    "Drive.history": NO_MASS
    + [
        "SpatialLimit.Regions.transfer",
        "SpatialLimit.Approx.criterion",
        "SpatialLimit.Protocol.reversible",
        "SpatialLimit.Boxes.transfer",
    ],
    "Chain.lower": NO_GAIN,
    "Chain.obstruction": NO_GAIN,
    "Chain.regional_gains": NO_MODEL,
    "Chain.balance_first": NO_MODEL,
    "Chain.weak_source": NO_MODEL,
    "Chain.comparison": NO_MASS,
    "Wave.positive": NO_MODEL,
    "Wave.vanishing": NO_MASS,
    "Wave.both": NO_MASS,
}

PLAN = ProofPlan(
    HERE / "Propagation.lean",
    NS,
    "propagation",
    760,
    {
        **spatial.LIMIT.expected,
        ("propagation", "def"): 153,
        ("propagation", "thm"): 313,
    },
    134,
    "9a9b73ead4e75079fbd1fbe1488b23fc54b7ff6be9b49f7f311099f0630879da",
    ROOTS,
    NEED,
    EXCLUDE,
    524,
    "a8af06731452d5e7bc86b7a8ae4c97f5617b8c43070abf3d79276dc60c958c07",
)


def controls(names, graph, kinds, report):
    def rejects(action, part):
        with contextlib.redirect_stdout(io.StringIO()):
            try:
                action()
            except ValueError as error:
                require(
                    part in str(error),
                    "Wrong failure in propagation test: " + str(error),
                )
            else:
                raise ValueError("Accepted a faulty propagation verification")

    rejects(
        lambda: check_axioms(names, report.replace("propext", "sorryAx", 1)),
        "Axiom report",
    )
    wrong = dict(kinds)
    wrong[NS + "Chain.region"] = ("library", "thm")
    rejects(lambda: paths(names, graph, wrong, PLAN), "Wrong owner")
    for name in ("Drive.history", "Schedule.survey", "Wave.both"):
        broken = dict(graph)
        broken[NS + name] = []
        rejects(lambda: paths(names, broken, kinds, PLAN), "Missing proof link")
    # An injected edge to the tail theorem changes the named-path
    # fingerprint. The reverse-map edge duplicates existing root paths
    # but introduces a forbidden dependency on the spatial gap test.
    # Additional external edges exercise the specific exclusions.
    for root, end, part in (
        (
            "Schedule",
            "Propagation.Mesh.tails",
            "Named dependencies of the supplement changed",
        ),
        (
            "Drive.resolves",
            "Propagation.Mesh.reversible",
            "Invalid exclusion Drive.resolves -> SpatialLimit.Approx.gap",
        ),
        ("Schedule", "SpatialLimit.Approx.covered", None),
        ("Drive.resolves", "ClosedChannel.Exposure.Record.bijective", None),
        ("Drive.history", "Intrinsic.Operator.Geometry.total", None),
        ("Chain.weak_source", "SpatialLimit.Shift.initial", None),
    ):
        require(end in PLAN.exclusions[root], "Control outside the exclusion list")
        broken = dict(graph)
        broken[NS + root] = graph[NS + root] + [PROJECT + end]
        rejects(
            lambda: paths(names, broken, kinds, PLAN),
            part or f"Invalid exclusion {root} -> {end}",
        )
    print(
        "Eleven controls rejected an extra axiom, a wrong module, three broken paths and six forbidden dependencies."
    )


def verify(names):
    require(
        (FORMAL / ".lake/build/lib/lean/SymmetryOrder.olean").is_file(),
        "Build SymmetryOrder first.",
    )
    with tempfile.TemporaryDirectory(prefix="symmetry-propagation-") as tmp:
        reports = {}
        for plan in (base.CHANNEL, spatial.LIMIT, PLAN):
            name = plan.source.stem
            print("Compiling", plan.source.name, "with warnings as errors.", flush=True)
            out = lean_call(
                "-R",
                "..",
                "-o",
                str(Path(tmp) / (name + ".olean")),
                "../" + plan.source.name,
                folder=tmp,
            )
            reports[name] = out
            if plan is PLAN:
                check_axioms(names, out)
            else:
                with contextlib.redirect_stdout(io.StringIO()):
                    check_axioms(inventory(plan), out)
                print("Verified", plan.named, "prior axiom reports.")
        print("Replaying all local declarations from upstream modules.", flush=True)
        out = lean_call(
            "--run", "../ChannelAudit.lean", "--propagation", "--list", folder=tmp
        )
        graph, kinds = term_graph(out, PLAN)
        for plan in (base.CHANNEL, spatial.LIMIT):
            with contextlib.redirect_stdout(io.StringIO()):
                paths(inventory(plan), graph, kinds, plan)
            print(
                "Rechecked archived proof paths and exclusions from", plan.source.name
            )
        paths(names, graph, kinds, PLAN)
        controls(names, graph, kinds, reports["Propagation"])


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--lean", action="store_true", help="compile and replay Lean")
    args = parser.parse_args()
    calculations()
    names = inventory(PLAN)
    print(f"Checked {len(names)} named propagation theorems.")
    if args.lean:
        verify(names)
    else:
        print("Source and finite checks only. Use --lean for proofs.")


if __name__ == "__main__":
    main()
