"""Check the network, moving-clock and work supplement.

Use --lean to elaborate all 58 supplement files, check every named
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

import check_control as control
from check_channel import (
    HERE, FORMAL, PROJECT, ProofPlan, check_axioms, digest, inventory,
    lean_call, paths, require, routes, term_graph,
)
from network_cases import calculations

NS = PROJECT + "Controller."
ARCHIVE = control.ARCHIVE
SOURCES = """PointerMeter ElasticClock ClockNetwork BlindClock NetworkEnergy CausalCylinder
LatticePair LatticePulse CylinderArray FarNoise ClockMaterial LapseBounds
MaterialLaw ClockRouting PlaneFlow RadialFlow TubeExperiment ForceStandard
StrokeWork ForceReading FieldWork DirectionalWork StrainClosure StressField
Unmarked SealedSystem MovingTube SmoothLoss HarmonicServo LineField
Carriers DriftingArray HybridHistory MirrorSignal PhaseField TwoHistories
SelfConsistent JointMirror HybridEnergy HybridTest HybridWork FiniteClock""".split()

# A complete public theorem inventory, recorded separately from dependencies.
FILES = {
    "PointerMeter": (39, "f3faf4ee23eabf1eab65132b5906ffcd1233c950732b32bd9e09b840ebf68e41"),
    "ElasticClock": (20, "bffc26d1a46a4cc2b6b7c92298311c6d06e774fac994337ba6349212f412b8cf"),
    "ClockNetwork": (64, "cc259f433bc3f7e67257815aa77569dbc6fbfa3eb0a83b5ea2a01d90b579ce61"),
    "BlindClock": (35, "ee7b2587c6651d1356f637c77f7bb0b161d88c0d78bf452e961812162e16dccc"),
    "NetworkEnergy": (46, "184050b10675cbfb1e8c1fd452c7b13384a096d5264423ec941c03753e66a63c"),
    "CausalCylinder": (34, "8c42ef95b7c94960a569ef1c904ccf46938f5a96cf29c7c5cfd2a54991508561"),
    "LatticePair": (41, "0bd1aa380624935226d4a4e029e454281c97c56ab5a875677681bfe5b00078ed"),
    "LatticePulse": (22, "fcbfdce222e3ff0e3fbd81340edfc788c271475c5b51c4ac2402b7234262707d"),
    "CylinderArray": (13, "f5fa3dc7fe2b75dce7c8118552fd81d519a86460e095c5fdb6fa1118f3a81df1"),
    "FarNoise": (27, "87903b43740d1e54673122159923ab6efa398d8a9ee2d19fc395d289cabc80c9"),
    "ClockMaterial": (11, "e63c5ff93f1e6adf6d6614a9ad30c4767f802c7ee19cc499af07af6b7a061d17"),
    "LapseBounds": (26, "41f324cfc4adc8dee307fdd00d945f80d729102138f3b9d879ef8484e063b84e"),
    "MaterialLaw": (15, "facd0b4cdee6d3c9eaab2e0d65e4d98db3b45cd77c5f79f19907f89a335774e6"),
    "ClockRouting": (18, "1a4f24234bbfe3b99de464ae7778ada8f7294e914b9f8dde19501b1541860303"),
    "PlaneFlow": (10, "227922260525e33229c1e8c3c9c430db4083b514c95ff4c0ec275ed176327850"),
    "RadialFlow": (17, "42ae0a5fc18d41291698c79d093eaba763c8e4aeb37a8d7c656d60fae5de5c8a"),
    "TubeExperiment": (21, "ff4a9cccb093ac33511c4bcd43dbf9a20d5d704b1cc53f95170ecd9631cc8a95"),
    "ForceStandard": (16, "e0acab38d04ec7defbb0cbe4b20d7411f1a8aee3a2f2a790cda47e4ab170b86e"),
    "StrokeWork": (15, "68a2275b64150d9116b5575cea5f058d8f1c3b2eab5f90fb86e47c8cce78f025"),
    "ForceReading": (11, "03593c4fd53d8175bb474cf31a0940ce66e926932b006a42f6aab1bdde21ad7a"),
    "FieldWork": (12, "ed972b8ebfa9d6d21b7f56c4605ffa1c7634f1a43948ab444d75c50d31c54066"),
    "DirectionalWork": (8, "2091016fa912901c80d7f2ca098220bea92b26959240823b13ce317ec3d60fa2"),
    "StrainClosure": (13, "9872d597f1a0a9f988080a80d3cc2cc565ce1dbba5b2eea2dea68b5a6eaab7e4"),
    "StressField": (12, "cfd9e3f97603770d5d5e1b44f9b8c4e9efee072d917f3b9a0e8879040647ac03"),
    "Unmarked": (11, "4374f7191a0b61c8cad6335e51f320c13ddc77222a3c760a3fd8b78fcde37a99"),
    "SealedSystem": (6, "4f03b0f8040e58bdf01fd56bf964600262a7142310fc5ed8b8b460e23d1844aa"),
    "MovingTube": (15, "1c625c79da8043b18b835e8c9f9f7eaf57df74313bb029076a9b7d92934e6046"),
    "SmoothLoss": (18, "3b9d9ffadd551ebfb21c46ca3a43a6e6fb53db9e616d040f2188e608912ed292"),
    "HarmonicServo": (17, "dfa71445c656c1ca1e1d5eaaa1d939e514b47957de25849f8be62b9fcc7e2adf"),
    "LineField": (16, "aca7814272df0f92c96c4aab262188fc29998b021dfa00ce8333794e5d6c3408"),
    "Carriers": (12, "b7dd8c9c250b57841c3a1952c83679d5f9d029ffd66ab5d03c4796a6c9ffe0c4"),
    "DriftingArray": (12, "268375002677c7da85509b0b3aecb76a01e5024b126fa0d64ff5c9ab7a3e5063"),
    "HybridHistory": (12, "03df2b5feda693e11b6b495487b722c2b19e47bdad83f1ed8c39992dd1d8a981"),
    "MirrorSignal": (10, "b040051ed3200ef90829c8d0b49600909908d6ea007ed923ca406baf4d7b3ae9"),
    "PhaseField": (6, "506b8c26a3df61a4c914acaaaf4570c0338eff7080c1940f460de588559a7d55"),
    "TwoHistories": (8, "659e7aba34b431f2b9e38bf2d6510eb7bccbed077ae334b6c3acbf5f70b26914"),
    "SelfConsistent": (8, "b1c9f679fa7d66690dbd9ccd5ca5acdc34517d89f8f9c9eb3b58f720a76f1197"),
    "JointMirror": (10, "0187e2f6eee567e359b882acd3879b3deedc57930d16ae6e55c276f92eb735f3"),
    "HybridEnergy": (10, "b37d1176c2d516b972b6890ba0b73b249450b381fa804011114a189ff42b1ee1"),
    "HybridTest": (8, "86c46fed7de5db6fc4b874e97c50f7fe1fa1ff53a8a9ee9667f0fd4d1bf1e3a3"),
    "HybridWork": (11, "9c2e40e3dafd0f5cfb90f6e36b9fac4e9ea4d604099282a960b29c262c942df5"),
    "FiniteClock": (9, "1ef4d53b34652bf8dd11a7a038d49c226aa6a22e64b5e0ced6c339010f4e4bdc"),
}

# The list includes every maximal named result as well as the critical
# intermediate steps selected below. Dependency discovery follows kernel
# terms, including types and generated declarations.
ROOTS = """
Pointer.Trials.bound Pointer.Meter.gains Pointer.Sharp.maximal Pointer.Law.coarser
Pointer.Log.rate Pointer.Trials.from_component Elastic.modulus_read Elastic.local_rate
Pointer.Certificate.rate Network.Layout.extend Network.Layout.coverage_iff
Network.Layout.witnessed Network.Array.two_scans Network.Array.regular_cut
Network.Array.strength Network.Array.bijective Network.Array.simultaneous
Network.Array.conservation Network.Array.interchange Pointer.Endpoint.continuous_clk
Pointer.Endpoint.present Pointer.Endpoint.blind Pointer.Endpoint.actual
Pointer.Endpoint.failure Network.Port.exact Network.Decoder.any
Network.Decoder.source_interval Network.Decoder.compare Network.Decoder.rigid
Network.Decoder.directional Network.Field.static Network.Field.integrated
Network.Field.same_domain Network.Field.finiteness Cylinder.captures Cylinder.tensor
Cylinder.redshift Cylinder.length Cylinder.travel Cylinder.vanishing Cylinder.infinite
Lattice.accessible Lattice.saturated Lattice.parallel Lattice.unbounded Lattice.terminal
Lattice.direct Lattice.flash_limit Lattice.nonuniform Material.Sample.readings
Material.stream_limit Material.Timeline.threshold Material.Timeline.gravitational
Material.Installation.strength Material.Installation.history Material.Timeline.exists_all
Material.domain Material.integrated Material.changing Material.invariant Lattice.Tube.terminal
Lattice.Tube.recovery Lattice.Tube.combined Material.Timeline.actual Material.Timeline.finite
Material.Timeline.any_scan Force.Stroke.independent Force.Needle.absolute
Force.Needle.positive_work Force.Needle.same_unit Force.Needle.reference_matters
Force.Assay.work Force.Assay.measured Force.Qubit.calibrates Force.Trial.exact Force.forecast
Force.Plate.unique Force.Plate.static Force.Plate.convergence Force.Plate.instrument
Force.Dynamic.unique Force.Dynamic.interval Force.Dynamic.calibrated Elastic.Edge.necessary
Elastic.Edge.failure Elastic.readback Elastic.Medium.control Elastic.Machine.law
Elastic.Machine.balance Elastic.Machine.strength Elastic.Machine.history Elastic.Machine.past
Elastic.Machine.strength_at Elastic.Machine.source Lattice.Tube.restoration
Lattice.Tube.instrument Moving.Path.metric Moving.Path.closed Moving.Matter.coupled
Moving.germ Moving.geometric Moving.loss Moving.regularity Moving.smooth_pair
Moving.Drive.past Moving.LineField.control Moving.LineField.local_phase Moving.Carriers.speed
Moving.Carriers.no_entry Moving.Carriers.ends Moving.Carriers.sensitivity
Moving.Carriers.all_times Moving.Rig.act Moving.Rig.history Moving.Hybrid.Family.unique
Moving.Hybrid.Family.estimates Moving.Hybrid.Family.limit Moving.Hybrid.Family.determines
Moving.Hybrid.Family.conservation Moving.Hybrid.eval Moving.Hybrid.Family.exchange
Moving.Instrument.last Moving.Instrument.switch Moving.Instrument.complete
Moving.Instrument.clocks Moving.Hybrid.amount Moving.Hybrid.split
Moving.Hybrid.Family.measured Moving.Hybrid.Meter.counts Moving.Hybrid.Meter.matched
Moving.Hybrid.Meter.error Moving.Hybrid.Meter.relation Moving.Hybrid.Meter.actual
Moving.Hybrid.Meter.rigid Moving.Hybrid.Survey.static Moving.Hybrid.Survey.motion
Moving.Instrument.limits Moving.Instrument.excess Moving.Reading.static Moving.Reading.scan
Moving.Instrument.conclusion Moving.Population.calibrated Moving.Population.coexist
""".split()


def local(s):
    return ["Controller." + x for x in s.split()]


# These are required transitive ancestors, with no mandated intermediate
# numbering. The complete list of named internal pairs is hashed as well.
CHAINS = {
    "Pointer.Trials.bound": "Pointer.Trials.residual Pointer.Trials.visibility "
        "Pointer.Trials.each Pointer.fringe",
    "Pointer.Sharp.maximal": "Pointer.Sharp.equality Pointer.Sharp.unit Pointer.Sharp.sends",
    "Pointer.Log.rate": "Pointer.Log.positive Pointer.Trials.bound",
    "Elastic.local_rate": "Elastic.certificate Elastic.rate Elastic.cone Elastic.exists_mode "
        "Elastic.dispersion",
    "Pointer.Certificate.rate": "Pointer.Log.rate Elastic.local_rate",
    "Network.Layout.coverage_iff": "Network.Layout.finite_ball Network.Layout.coverage "
        "Network.Layout.delay_floor Network.Layout.wellFounded",
    "Network.Layout.extend": "Network.Layout.Reach.follow",
    "Network.Layout.witnessed": "Network.Layout.floor Network.Layout.edge Network.Layout.test",
    "Network.Array.strength": "Network.Array.finite_near Network.Array.ceiling "
        "Network.Array.two_scans Pointer.Certificate.rate",
    "Network.Array.two_scans": "Network.Layer.scan Network.Array.reverse Network.Array.swap "
        "Network.Array.brief",
    "Network.Array.bijective": "Network.Array.direct Network.Array.reversed "
        "Network.Array.regular_cut",
    "Network.Array.conservation": "Network.Array.together Network.Array.locality "
        "Network.Array.bijective Network.Array.two_scans",
    "Network.Array.interchange": "Network.Array.spatial Network.Array.temporal "
        "Network.Array.full_space Network.Array.full_time Network.Array.across_back",
    "Network.Array.simultaneous": "Network.Array.together Network.Array.locality",
    "Network.Array.regular_cut": "Network.Array.single Network.Array.jump",
    "Pointer.Endpoint.failure": "Pointer.Endpoint.calibration Pointer.Endpoint.rate "
        "Pointer.Endpoint.unbounded Pointer.Endpoint.no_terminal Pointer.Endpoint.law "
        "Pointer.Endpoint.distance",
    "Pointer.Endpoint.blind": "Pointer.Law.zero Pointer.Endpoint.distance",
    "Network.Port.exact": "Network.Resolution.best Network.Resolution.pythagoras "
        "Network.Port.physical Network.Port.optimal",
    "Network.Decoder.source_interval": "Network.Decoder.limit Network.Decoder.resolved "
        "Network.Decoder.transmit Network.Port.exact",
    "Network.Decoder.directional": "Network.Decoder.load Network.calibrated Network.Decoder.fair",
    "Network.Field.integrated": "Network.Field.local_bound Network.Field.change "
        "Network.Field.prediction",
    "Network.Field.finiteness": "Network.Field.comparison Network.Field.relative "
        "Network.Field.bracket",
    "Cylinder.travel": "Cylinder.flight Cylinder.speed",
    "Lattice.accessible": "Lattice.projection Lattice.complete Network.Port.implement",
    "Lattice.saturated": "Lattice.gap Lattice.normal",
    "Lattice.parallel": "Lattice.moved Lattice.gate Cylinder.many",
    "Lattice.unbounded": "Lattice.redshift Cylinder.many",
    "Lattice.terminal": "Lattice.prepared Lattice.unchanged Lattice.fixed",
    "Lattice.direct": "Lattice.resolved Lattice.accessible Lattice.normal",
    "Lattice.flash_limit": "Lattice.explosion Lattice.thinning Lattice.intense Lattice.balance "
        "Lattice.readout Lattice.split",
    "Material.Timeline.threshold": "Material.Timeline.complete Material.Timeline.escape "
        "Material.Profile.steep Material.Profile.moderate",
    "Material.Installation.history": "Material.Installation.isolated Material.Wiring.cover "
        "Material.Timeline.project Network.Array.conservation",
    "Material.Timeline.exists_all": "Material.Radial.solve Material.Plane.globalPath "
        "Material.Plane.existsPath",
    "Material.domain": "Material.admissible Material.Timeline.exists_all",
    "Lattice.Tube.combined": "Lattice.Tube.coupled Lattice.flash_limit Lattice.Tube.threshold",
    "Force.Needle.absolute": "Force.Stroke.difference Force.Stroke.integrable "
        "Force.Stroke.derivative Force.Needle.vector",
    "Force.Needle.reference_matters": "Force.Standard.test Force.Needle.anisotropic "
        "Force.Needle.absolute",
    "Force.Assay.measured": "Force.Assay.unchanged Force.Needle.absolute",
    "Force.Qubit.calibrates": "Force.Qubit.observed Force.Qubit.axes Force.Qubit.pure",
    "Force.Plate.static": "Force.Plate.packet Network.Field.static Force.Needle.absolute "
        "Network.Decoder.transmit",
    "Force.Dynamic.calibrated": "Force.Qubit.calibrates Force.Dynamic.prediction "
        "Force.Dynamic.relation Network.Decoder.fair",
    "Force.Dynamic.interval": "Force.Trial.certified Force.Dynamic.meter Force.Dynamic.drift",
    "Elastic.Edge.failure": "Elastic.local_rate Pointer.Endpoint.rate",
    "Elastic.Edge.necessary": "Elastic.Edge.sharp Elastic.Edge.values",
    "Moving.Carriers.speed": "Moving.Carriers.velocity Moving.LineField.lapse "
        "Elastic.Response.balance",
    "Elastic.Medium.control": "Elastic.Medium.physical Elastic.Response.test "
        "Elastic.Response.balance Elastic.certificate",
    "Elastic.Machine.strength_at": "Elastic.Machine.bound Elastic.Medium.control",
    "Elastic.Machine.history": "Elastic.Machine.isolated Elastic.Machine.exponent "
        "Network.Array.conservation Material.Timeline.threshold Elastic.Response.balance",
    "Lattice.Tube.restoration": "Elastic.Machine.history Lattice.Tube.secure Lattice.full "
        "Lattice.sonic",
    "Lattice.Tube.instrument": "Lattice.Tube.calibration Force.Needle.absolute "
        "Material.Timeline.distant",
    "Moving.Path.closed": "Moving.Path.confined Moving.Path.segment Moving.Path.upper "
        "Cylinder.both",
    "Moving.Matter.coupled": "Moving.Matter.input Moving.Matter.test Elastic.Response.equal "
        "Moving.Path.metric",
    "Moving.geometric": "Moving.Path.invariant Moving.Path.witness Moving.flow",
    "Moving.loss": "Moving.late Moving.early Moving.Path.read",
    "Moving.Drive.past": "Moving.Drive.same Moving.Drive.later Moving.Drive.bound "
        "Moving.Drive.shift Moving.Drive.light",
    "Moving.LineField.control": "Moving.LineField.read Elastic.Response.test Elastic.certificate",
    "Moving.LineField.local_phase": "Moving.LineField.grad Moving.LineField.count "
        "Moving.Meridian.shape Moving.Meridian.integral",
    "Moving.Carriers.all_times": "Moving.Carriers.identifies Moving.Carriers.velocity "
        "Moving.Carriers.parallel Moving.Carriers.outside Moving.Drive.same "
        "Moving.LineField.local_phase",
    "Moving.Rig.history": "Network.Array.conservation Moving.Rig.isolated Moving.Rods.secure "
        "Moving.Rods.delay Moving.Path.segment",
    "Moving.Hybrid.Family.unique": "Moving.Hybrid.Family.runs Moving.Drive.same "
        "Moving.Carriers.identifies",
    "Moving.Hybrid.Family.limit": "Moving.Hybrid.Family.operation Moving.Hybrid.Family.inversion "
        "Network.Array.simultaneous",
    "Moving.Hybrid.Family.conservation": "Moving.Hybrid.Family.unique Network.Array.bijective "
        "Moving.Carriers.velocity",
    "Moving.Hybrid.Family.exchange": "Moving.Hybrid.hidden Moving.Hybrid.separate "
        "Moving.Hybrid.Family.at_output",
    "Moving.Instrument.switch": "Moving.Hybrid.Family.exchange Moving.Pair.visible "
        "Moving.Pair.parallel Moving.Instrument.actual Moving.Instrument.passage",
    "Moving.Instrument.complete": "Moving.Instrument.finite Moving.Instrument.held "
        "Moving.Instrument.eigen Lattice.fixed",
    "Moving.Hybrid.split": "Moving.Hybrid.amount Moving.Hybrid.contraction Moving.Hybrid.gain",
    "Moving.Hybrid.Family.measured": "Moving.Hybrid.Family.weighted "
        "Moving.Hybrid.Family.conservation Moving.Hybrid.amount",
    "Moving.Hybrid.Meter.counts": "Moving.Hybrid.Family.weighted Moving.Hybrid.fibre",
    "Moving.Hybrid.Meter.actual": "Moving.Hybrid.Meter.counts Force.Dynamic.calibrated "
        "Force.Needle.absolute Moving.Carriers.velocity",
    "Moving.Hybrid.Survey.static": "Moving.Hybrid.Survey.values Moving.Hybrid.Meter.counts "
        "Force.Plate.static Force.Needle.absolute Network.Field.static",
    "Moving.Instrument.limits": "Moving.Instrument.signal Moving.Instrument.setting "
        "Moving.Hybrid.contraction Lattice.flash_limit",
    "Moving.Instrument.excess": "Moving.Hybrid.distinct Moving.Hybrid.full",
    "Moving.Reading.scan": "Moving.Reading.physical Force.Needle.absolute",
    "Moving.Instrument.conclusion": "Moving.Instrument.forecast Moving.Instrument.density "
        "Moving.Instrument.response Moving.Reading.convergence Moving.Reading.unbounded "
        "Moving.Hybrid.Meter.counts",
    "Moving.Population.coexist": "Moving.Population.no_upper Moving.Population.exact_count "
        "Moving.Population.conserved Moving.Reading.unbounded",
}

NEED = {
    "Pointer.Trials.bound": ["Controller.Source.expand", "Controller.Source.measured",
        "Controller.mix_bound"],
    "Pointer.Sharp.maximal": ["Controller.Source.eval_basic", "Controller.Source.tested"],
    "Elastic.local_rate": ["Controller.Contact.zero_input"],
    "Network.Array.strength": ["Controller.Ticks.maximum", "Controller.Contact.zero_input"],
    "Network.Array.regular_cut": ["Controller.Ticks.resolution"],
    "Network.Array.bijective": ["SpatialLimit.dense_extension", "Propagation.recovery"],
    "Network.Array.conservation": ["ClosedChannel.value", "Reaction.Joint.formulas"],
    "Network.Port.exact": ["Prediction.Trial.universal", "Intrinsic.Exchange.risk"],
    "Network.Decoder.rigid": ["Controller.Tag.Lab.gain", "Controller.Tag.Plate.recover",
        "Controller.Tag.Sphere.calibrate"],
    "Network.Decoder.directional": ["Reaction.Cell.proper", "Reaction.Cell.directional"],
    "Network.Field.static": ["Controller.Cone.Recorder.fixed_label", "Intrinsic.Rulers.rigid"],
    "Material.Timeline.gravitational": ["Intrinsic.Spherical.Jet.tensor"],
    "Material.Timeline.any_scan": ["Intrinsic.scan"],
    "Force.Plate.convergence": ["Intrinsic.Tails.iff_finite"],
    "Force.Plate.instrument": ["Reaction.Joint.formulas"],
    "Force.Dynamic.calibrated": ["Reaction.Cell.directional", "Controller.Tag.Lab.gain",
        "Controller.Tag.Plate.recover", "Reaction.Joint.formulas"],
    "Moving.Path.metric": ["Intrinsic.Spherical.Jet.tensor"],
    "Moving.Hybrid.Family.conservation": ["Prediction.State.transport", "Propagation.recovery"],
    "Moving.Hybrid.amount": ["Rate.weighted_total", "Prediction.Trial.decompose"],
    "Moving.Hybrid.Survey.static": ["Intrinsic.Rulers.rigid",
        "Controller.Cone.Recorder.fixed_label"],
    "Moving.Hybrid.Meter.actual": ["Reaction.Cell.directional", "Controller.Tag.Lab.gain",
        "Prediction.State.transport"],
    "Moving.Reading.scan": ["Intrinsic.scan"],
    "Moving.Instrument.conclusion": ["Intrinsic.Spherical.Jet.tensor",
        "Prediction.State.transport", "Rate.weighted_total"],
}

# Negative checks are on kernel-term ancestry, not on informal
# equivalence of hypotheses. The older exclusion lists are extended.
NO_WORK = control.NO_TARGET + local("""
    Force.Needle.absolute Force.Dynamic.relation Force.Dynamic.calibrated
    Force.Plate.reports Force.Plate.static Force.Plate.convergence Network.Field.static
    Network.Decoder.rigid Network.Decoder.directional Moving.Reading.reports
    Moving.Hybrid.Meter.relation Moving.Hybrid.Meter.actual Moving.Hybrid.Meter.rigid
    Moving.Hybrid.Survey.static Moving.Instrument.conclusion Moving.Population.coexist""")
NO_OUTCOME = list(dict.fromkeys(control.NO_LIMIT_RESULT + NO_WORK + local("""
    Elastic.certificate Elastic.local_rate Pointer.Trials.bound Pointer.Log.rate
    Network.Array.strength Network.Array.bijective Network.Array.conservation
    Network.Layout.witnessed Network.Layout.test Network.Array.interchange
    Material.Profile.moderate Material.Timeline.threshold Material.Timeline.gravitational
    Material.Installation.strength Material.Installation.history
    Elastic.Response.balance Elastic.Medium.control Elastic.Machine.history
    Moving.Rig.act Moving.Rods.secure Moving.Rig.history Moving.LineField.control
    Moving.Carriers.velocity Moving.Carriers.all_times Moving.Drive.same
    Moving.Hybrid.Family.unique Moving.Hybrid.Family.conservation Moving.Hybrid.amount
    Moving.Hybrid.Family.measured Moving.Hybrid.Meter.counts""")))
NO_PRICE = local("""
    Force.Needle.absolute Force.Needle.bias Force.Standard.test Force.Dynamic.relation
    Moving.Reading.rate Moving.Instrument.prediction Moving.Instrument.forecast""")
NO_FORCE_MODEL = local("""
    Network.Decoder.transmit Moving.Hybrid.Meter.counts Moving.Hybrid.amount
    Force.Standard.test Force.Standard.calibration Force.Dynamic.relation
    Force.Plate.static Moving.Reading.absolute Moving.Hybrid.Meter.actual
    Moving.Instrument.forecast""")
NO_IDENTIFIER = local("""
    Moving.Drive.same Moving.Drive.past Moving.Hybrid.Family.unique
    Moving.Hybrid.Family.conservation Network.Array.bijective
    Moving.Hybrid.Family.transport Moving.Carriers.all_times""")
# A signal in Rig is stated using the derived, subluminal clock path.
# Verify both required dependencies and the absence of any bypass.
KINEMATICS = local("Elastic.Response.balance Moving.Carriers.velocity")
MOUNTS = ("Moving.Rig", "Moving.Rig.closed", "Moving.Hybrid.Family", "Moving.Hybrid.Meter")
EXCLUDE = {
    **{n: [k for k in NO_OUTCOME if k not in KINEMATICS] for n in MOUNTS},
    **{n: NO_OUTCOME for n in """
      Pointer.Law Pointer.Meter Pointer.Trials Pointer.Log Pointer.Certificate
      Elastic.shear Elastic.mode Elastic.causal Elastic.assay Elastic.Response.physical
      Elastic.Response.stress Elastic.Response.tensor Elastic.Medium
      Network.Layout Network.Layout.covered Network.Layout.witness
      Network.Array Network.Array.isolated Network.Decoder
      Material.Sample Material.Profile Material.Timeline Material.Timeline.capture
      Material.Installation Material.Wiring Elastic.Machine Elastic.Machine.sealed
      Moving.LineField Moving.Carriers Moving.Carriers.station Moving.Drive
      Moving.Drive.operates Moving.Hybrid.mirror Moving.Hybrid.even
      Moving.Hybrid.symmetry Moving.Hybrid.order
      Force.Needle Force.Needle.Test Force.Stroke Force.Needle.identifiesWork
    """.split()},
    **{n: NO_WORK for n in """
      Network.Array.strength Network.Array.conservation Network.Port.exact
      Material.Timeline.threshold Material.Installation.history
      Elastic.Machine.strength_at Elastic.Machine.history Moving.Drive.same
      Moving.Carriers.all_times Moving.Rig.history
      Moving.Hybrid.Family.limit Moving.Hybrid.Family.conservation
      Moving.Hybrid.Meter.counts Moving.Hybrid.Family.measured
    """.split()},
    **{n: NO_FORCE_MODEL for n in """
      Force.Needle.vector Force.Stroke.difference Force.Needle.absolute Force.Assay.work
    """.split()},
    "Moving.Hybrid.Family.unique": NO_PRICE + local("Moving.Hybrid.Family.conservation"),
    "Moving.geometric": NO_IDENTIFIER,
    "Moving.loss": NO_IDENTIFIER,
    "Moving.Drive.bound": NO_IDENTIFIER,
    "Moving.Carriers.velocity": NO_WORK + NO_IDENTIFIER,
    "Moving.LineField.local_phase": NO_IDENTIFIER,
    "Elastic.Machine.bound": local("Pointer.Log.minimum Pointer.Log.rate Pointer.Trials.bound"),
    "Moving.Rig.act": local("Pointer.Log.minimum Pointer.Log.rate Pointer.Trials.bound"),
    "Force.Plate.static": local("Moving.Reading.static Rulers.Survey.static"),
    "Moving.Hybrid.Survey.static": local("Moving.Reading.static Rulers.Survey.static"),
    "Moving.Hybrid.Meter.actual": local("Moving.Hybrid.Meter.rigid Moving.Reading.static"),
    "Moving.Instrument.excess": local("Network.Decoder.transmit Moving.Instrument.response"),
    "Moving.Population.exact_count": NO_WORK,
}

def check_mounts(graph):
    """Only construction of the typed causal path may import its kinematics."""
    sub = dict(graph)
    sub[NS + "Moving.Carriers.path"] = []
    for key in MOUNTS:
        full = routes(graph, NS + key)
        cut = routes(sub, NS + key)
        for term in KINEMATICS:
            require(PROJECT + term in full, "Missing kinematic proof in " + key)
            require(PROJECT + term not in cut, "Kinematic bypass in " + key)
    print("Checked", len(KINEMATICS)*len(MOUNTS),
          "required kinematic dependencies and all bypass exclusions.")


PROJECT_COUNTS = {
    **control.PLAN.expected,
    ("PointerMeter", "def"): 73, ("PointerMeter", "thm"): 91,
    ("ElasticClock", "def"): 34, ("ElasticClock", "thm"): 47,
    ("ClockNetwork", "def"): 101, ("ClockNetwork", "thm"): 115,
    ("BlindClock", "def"): 20, ("BlindClock", "thm"): 63,
    ("NetworkEnergy", "def"): 36, ("NetworkEnergy", "thm"): 81,
    ("CausalCylinder", "def"): 14, ("CausalCylinder", "thm"): 58,
    ("LatticePair", "def"): 19, ("LatticePair", "thm"): 106,
    ("LatticePulse", "def"): 17, ("LatticePulse", "thm"): 73,
    ("CylinderArray", "def"): 7, ("CylinderArray", "thm"): 33,
    ("FarNoise", "def"): 13, ("FarNoise", "thm"): 56,
    ("ClockMaterial", "def"): 42, ("ClockMaterial", "thm"): 38,
    ("LapseBounds", "def"): 6, ("LapseBounds", "thm"): 40,
    ("MaterialLaw", "def"): 19, ("MaterialLaw", "thm"): 29,
    ("ClockRouting", "def"): 47, ("ClockRouting", "thm"): 46,
    ("PlaneFlow", "def"): 3, ("PlaneFlow", "thm"): 11,
    ("RadialFlow", "def"): 5, ("RadialFlow", "thm"): 22,
    ("TubeExperiment", "def"): 10, ("TubeExperiment", "thm"): 47,
    ("ForceStandard", "def"): 26, ("ForceStandard", "thm"): 47,
    ("StrokeWork", "def"): 21, ("StrokeWork", "thm"): 43,
    ("ForceReading", "def"): 40, ("ForceReading", "thm"): 29,
    ("FieldWork", "def"): 8, ("FieldWork", "thm"): 22,
    ("DirectionalWork", "def"): 2, ("DirectionalWork", "thm"): 10,
    ("StrainClosure", "def"): 8, ("StrainClosure", "thm"): 36,
    ("StressField", "def"): 21, ("StressField", "thm"): 29,
    ("Unmarked", "def"): 24, ("Unmarked", "thm"): 25,
    ("SealedSystem", "def"): 4, ("SealedSystem", "thm"): 26,
    ("MovingTube", "def"): 23, ("MovingTube", "thm"): 34,
    ("SmoothLoss", "def"): 8, ("SmoothLoss", "thm"): 33,
    ("HarmonicServo", "def"): 36, ("HarmonicServo", "thm"): 41,
    ("LineField", "def"): 37, ("LineField", "thm"): 40,
    ("Carriers", "def"): 15, ("Carriers", "thm"): 19,
    ("DriftingArray", "def"): 42, ("DriftingArray", "thm"): 37,
    ("HybridHistory", "def"): 26, ("HybridHistory", "thm"): 29,
    ("MirrorSignal", "def"): 5, ("MirrorSignal", "thm"): 17,
    ("PhaseField", "def"): 5, ("PhaseField", "thm"): 25,
    ("TwoHistories", "def"): 6, ("TwoHistories", "thm"): 34,
    ("SelfConsistent", "def"): 2, ("SelfConsistent", "thm"): 18,
    ("JointMirror", "def"): 4, ("JointMirror", "thm"): 25,
    ("HybridEnergy", "def"): 31, ("HybridEnergy", "thm"): 20,
    ("HybridTest", "def"): 2, ("HybridTest", "thm"): 21,
    ("HybridWork", "def"): 5, ("HybridWork", "thm"): 25,
    ("FiniteClock", "def"): 1, ("FiniteClock", "thm"): 10,
}
PLAN = ProofPlan(
    HERE / "PointerMeter.lean", NS, "network", 815, PROJECT_COUNTS, 745,
    "34db951d0ddcf42420ce6ab4917154b7b10bb98c478654cca22e8ee37a634cc1", ROOTS, NEED, EXCLUDE, 10567,
    "e60ee827a5e0d0ff46bbac81e629a6409f7f55fde9c799ddbb0c48e9675b98ea",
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
    print(f"Checked {len(names)} named theorems in {len(out)} network modules.")
    return out


def relabel(owners, parts):
    return {n: ("network" if group in parts else group, k)
            for n, (group, k) in owners.items()}


def inspect(parts, graph, owners):
    for owner, names in parts.items():
        for name in names:
            require(owners.get(name) == (owner, "thm"), "Wrong module for " + name)
    kinds = relabel(owners, parts)
    with contextlib.redirect_stdout(io.StringIO()):
        control.inspect(control.sources(), graph, owners)
    print("Confirmed archived paths and exclusions for all four previous supplements.")
    names = [key for part in parts.values() for key in part]
    require(set(NEED) | set(CHAINS) <= set(ROOTS), "Critical root omitted")
    check_mounts(graph)
    check_steps(graph, kinds)
    paths(names, graph, kinds, PLAN)


def check_steps(graph, kinds):
    n = 0
    for start, steps in CHAINS.items():
        seen = routes(graph, NS + start)
        for key in steps.split():
            require(NS + key in seen and kinds[NS + key] == ("network", "thm"),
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
    wrong[NS + "Moving.Drive.same"] = ("PointerMeter", "thm")
    rejects(lambda: inspect(parts, graph, wrong), "Wrong module")
    rejects(lambda: check_axioms(parts["PointerMeter"], report.replace("propext", "sorryAx", 1)),
            "Axiom report")
    failures = (
        "Elastic.local_rate", "Pointer.Trials.bound", "Network.Array.conservation",
        "Elastic.Machine.history", "Moving.Carriers.all_times", "Moving.Drive.past",
        "Moving.Hybrid.Family.conservation", "Moving.Instrument.switch",
        "Moving.Hybrid.Meter.actual", "Moving.Hybrid.Survey.static",
        "Moving.Instrument.conclusion", "Moving.Population.coexist",
    )
    for start in failures:
        broken = dict(graph)
        broken[NS + start] = []
        rejects(lambda: check_steps(broken, relabel(owners, parts)), "Critical link missing")
    # The impossible graphs never enter the kernel or the actual audit.
    additions = (
        ("Pointer.Trials", "Pointer.Trials.bound"),
        ("Elastic.Response.stress", "Elastic.Response.balance"),
        ("Elastic.Machine.sealed", "Elastic.Machine.history"),
        ("Network.Layout.covered", "Network.Layout.witnessed"),
        ("Network.Array", "Network.Array.bijective"),
        ("Material.Timeline.capture", "Material.Profile.moderate"),
        ("Moving.Drive.operates", "Moving.Drive.same"),
        ("Moving.Carriers", "Moving.Carriers.velocity"),
        ("Moving.Drive.bound", "Moving.Hybrid.Family.unique"),
        ("Moving.Rig.act", "Pointer.Log.rate"),
        ("Moving.Hybrid.order", "Moving.Hybrid.amount"),
        ("Force.Needle.Test", "Force.Needle.absolute"),
        ("Force.Needle.absolute", "Moving.Hybrid.Meter.actual"),
        ("Moving.Hybrid.Family.conservation", "Force.Plate.static"),
        ("Moving.Hybrid.Meter.counts", "Moving.Hybrid.Meter.actual"),
        ("Moving.Hybrid.Survey.static", "Moving.Reading.static"),
        ("Moving.Hybrid.Meter.actual", "Moving.Hybrid.Meter.rigid"),
        ("Moving.Population.exact_count", "Moving.Reading.reports"),
    )
    for start, end in additions:
        bad = dict(graph)
        bad[NS + start] = graph[NS + start] + [NS + end]
        focused = replace(PLAN, roots=[], dependencies={}, exclusions={start: EXCLUDE[start]},
                          local_count=0, paths_digest=digest([]))
        rejects(lambda: paths([], bad, owners, focused), "Invalid exclusion")
    for key in MOUNTS:
        for term in KINEMATICS:
            bypass = dict(graph)
            bypass[NS + key] = graph[NS + key] + [PROJECT + term]
            rejects(lambda: check_mounts(bypass), "Kinematic bypass in " + key)
    cut = dict(graph)
    cut[NS + "Moving.Carriers.path"] = []
    rejects(lambda: check_mounts(cut), "Missing kinematic proof")
    count = len(MOUNTS)*len(KINEMATICS)
    total = 3 + len(failures) + len(additions) + count
    print(f"Rejected all {total} alterations (one owner, "
          f"one extra axiom, {len(failures)} broken paths and {len(additions)} "
          f"forbidden dependencies, one missing path proof and {count} bypasses).")


def verify(parts):
    require((FORMAL / ".lake/build/lib/lean/SymmetryOrder.olean").is_file(),
            "Build SymmetryOrder with Lake first.")
    prior = {p.source.stem: inventory(p) for p in ARCHIVE}
    prior.update(control.sources())
    with tempfile.TemporaryDirectory(prefix="symmetry-network-") as tmp:
        first = None
        for module, names in {**prior, **parts}.items():
            print("Compiling", module + ".lean", "with warnings as errors.", flush=True)
            out = lean_call("-R", "..", "-o", str(Path(tmp) / (module + ".olean")),
                            "../" + module + ".lean", folder=tmp)
            if module == "PointerMeter":
                first = out
            if module in prior:
                with contextlib.redirect_stdout(io.StringIO()):
                    check_axioms(names, out)
                print("Verified", len(names), "prior axiom reports.")
            else:
                check_axioms(names, out)
        print("Replaying all local declarations over upstream modules.", flush=True)
        out = lean_call("--run", "../NetworkAudit.lean", "--list", folder=tmp)
        graph, owners = term_graph(out, PLAN)
        inspect(parts, graph, owners)
        controls(parts, graph, owners, first)
    print("NETWORK VERIFICATION PASSED")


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
