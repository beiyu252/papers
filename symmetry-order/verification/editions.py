"""Consistency tests for the two editions of the symmetry–order preprint.

These checks compare artifacts. They neither prove mathematical assertions nor
certify the semantic equivalence of the prose. Only the standard library is used.
"""

from __future__ import annotations

from dataclasses import dataclass
from pathlib import Path
import re

ROOT = Path(__file__).resolve().parent
PROOF_REVISION = "d39af03d54c07c7d1863c5fee811ed8c6d101dab"
RUN_REVISION = "7679352dd210395ced713d586c1d1c4ba0f6acf9"
CHANNEL_REVISION = "bdcf311a54927b7b14692ecd2b04443771701b72"
CIRCUIT_REVISION = "f421157212c6493b19e8b10eeeb98a89cec8ceff"
NETWORK_PROOF_REVISION = "3b1bc07b8855cb9528d44c8cf3bbf3dbae24da63"
CALIBRATION_PROOF_REVISION = "00c7c9b6960d556d098c427d9c902399dddd6325"
CONTROL_REVISION = "af5beea725934cdda8311df99bdec18af747220e"
CONTROL_PROOF_REVISION = "43e792b250b6a40b0dc092dc4326bd4ea5122b41"
SCALE_REVISION = "d9fe34820a34199f1e04584670c262df17245504"
LABORATORY_REVISION = "c5795b8d78affe399bc4001d60ac17d00e78d722"
PAIR_REVISION = "7bf1b9c0110cd7db63874beb9c35cfc4a0834020"
RECEIVER_REVISION = "c58b3fad9e7a9bb27244a8212c080a55f4c04610"
TRACE_ROOTS = (
    ("gravitational_energy", 20),
    ("gyroscope_energy", 18),
    ("sampled_energy", 13),
    ("fixed_prediction", 22),
    ("Radial.Kinetic.Gas.particles_to_gravity", 21),
    ("Radial.ScalarCycle.counterexample", 25),
    ("Rate.Test.iff_all", 15),
    ("Rate.whole", 28),
    ("Rate.moving", 11),
    ("Rate.predict", 20),
    ("Rate.Shape.counterexample", 24),
    ("Rate.QShape.conservation", 14),
    ("Rate.Tomography.minimax", 12),
    ("Rate.Tomography.cstar_iff", 10),
    ("Rate.Tomography.stationary", 23),
    ("Rate.Stretch.spatial", 14),
    ("Rate.Stretch.quantum", 15),
    ("Rate.Ripple.optimal", 7),
    ("Rate.Ripple.sampled_bound", 10),
    ("Rate.Shape.Lens.Leaf.integrated", 10),
    ("Rate.Shape.Lens.Scans.bounds", 12),
    ("Rate.Shape.Lens.Scans.counterexample", 20),
    ("Rate.Shape.Lens.Scans.gap_from_gains", 19),
    ("Rate.Shape.Sharp.separator", 12),
    ("Rate.Shape.Sharp.Family.two_speed", 14),
    ("Rate.Shape.Sharp.optimized_gap", 9),
    ("Rate.Shape.Sharp.minimax", 5),
    ("Rate.Shape.Sharp.physical", 16),
    ("Rate.Shape.Sharp.Stability.optimal", 8),
    ("Rate.Shape.Sharp.Stability.normalized", 7),
    ("Rate.Shape.Sharp.Rod.fields", 11),
    ("Rate.Shape.Sharp.Rod.obstruction", 15),
    ("Rate.Shape.Sharp.Rod.attains", 6),
    ("Directional.Branch.isolated_pair", 14),
    ("Directional.Branch.faithful", 6),
    ("Directional.Branch.steep", 4),
    ("Directional.Response.propagate", 8),
    ("Directional.Response.finite", 7),
    ("Directional.Response.real_test", 13),
    ("Directional.Response.Network.full", 5),
    ("Directional.Response.Network.identifies", 5),
    ("Directional.Response.Spin.tomography", 5),
    ("Directional.Response.Quadratic.tomography", 10),
    ("Directional.Response.cauchy", 5),
    ("Directional.Field.Model.isolate", 9),
    ("Directional.Axes.all_lengths", 4),
    ("Directional.Axes.shear_gain", 4),
    ("Directional.Axes.rest", 4),
    ("Directional.Axes.rotate", 3),
    ("Directional.Axes.optimal", 2),
    ("Directional.Axes.seven", 3),
    ("Directional.Axes.necessary", 4),
    ("Directional.Axes.independent", 3),
    ("Directional.Axes.dark_seven", 6),
    ("Directional.Axes.sharp", 4),
    ("Directional.Axes.saturation", 3),
    ("Directional.Axes.rods", 5),
    ("Directional.Survey.criterion", 5),
    ("Directional.Survey.gravity", 4),
    ("Directional.Survey.stationary", 3),
    ("Directional.Survey.closed_system", 15),
    ("Directional.Survey.field_system", 8),
    ("Directional.Survey.quantum_system", 8),
    ("Directional.Revisit.blind", 4),
    ("Directional.Revisit.resolves", 3),
    ("Directional.Filtered.shear_gain", 6),
    ("Directional.Filtered.Pauli.blind", 6),
    ("Directional.Filtered.radius", 5),
    ("Directional.Filtered.Twin.exact_range", 5),
    ("Directional.Filtered.Twin.minimax", 5),
    ("Directional.Filtered.Twin.minimum", 9),
    ("Directional.Filtered.change", 4),
    ("Directional.Filtered.chain", 10),
    ("Directional.Survey.from_rods", 16),
    ("Directional.Hopf.whole", 7),
    ("Directional.Hopf.two_totals", 5),
    ("Directional.Berger.At.full", 2),
    ("Directional.Berger.forecast", 5),
    ("Directional.Berger.Orbit.predict", 10),
    ("Directional.Berger.Ensemble.chain", 18),
    ("Directional.Taub.vacuum", 9),
    ("Directional.Taub.anchor_pair", 6),
    ("Directional.Taub.equal", 3),
    ("Directional.Taub.no_factor", 8),
    ("Directional.Taub.axis", 5),
    ("Directional.Berger.Matter.Path.reduce", 9),
    ("Directional.Berger.Matter.Path.comoving", 7),
    ("Directional.Berger.Matter.same", 6),
    ("Directional.Berger.Matter.Path.forecast", 6),
    ("Directional.Berger.Matter.Laboratory.forced", 5),
    ("Directional.Berger.Matter.Laboratory.full", 21),
    ("Directional.Berger.Matter.Standing.stress_same", 5),
    ("Directional.Berger.Matter.Standing.observe_all", 6),
    ("Directional.Berger.Matter.Standing.realized", 16),
    ("Directional.Taub.crossing", 10),
    ("Directional.Outer.separates", 4),
    ("Directional.Outer.radial", 7),
    ("Directional.Outer.compare", 12),
    ("Directional.Berger.Output.coupled", 6),
    ("Directional.Berger.Output.test", 6),
    ("Directional.Berger.Matter.Laboratory.power_test", 13),
    ("Directional.Berger.Output.descends", 6),
    ("Directional.Berger.Output.zero_crossing", 5),
    ("Directional.Berger.Output.maximum", 8),
    ("Directional.Berger.Ensemble.drift", 10),
    ("Directional.Taub.synchronized", 6),
    ("Directional.Taub.two_histories", 11),
    ("Directional.Berger.Trace.reads", 8),
    ("Directional.Berger.Trace.invert", 6),
    ("Directional.Berger.Trace.found", 7),
    ("Directional.Berger.Trace.timed", 14),
    ("Directional.Berger.Trace.identifies", 7),
    ("Directional.Taub.third_gap", 7),
    ("Directional.Taub.optimal", 18),
    ("Kasner.Spectrum.characteristic", 9),
    ("Kasner.Spectrum.invariant", 4),
    ("Kasner.Spectrum.orientation", 5),
    ("Kasner.Powers.vacuum", 4),
    ("Kasner.Powers.curved", 3),
    ("Kasner.transfer", 10),
    ("Kasner.Powers.moment", 7),
    ("Kasner.coincide", 7),
    ("Kasner.single", 8),
    ("Kasner.Graph.covers", 3),
    ("Kasner.Surface.metric", 3),
    ("Kasner.Surface.spatial", 1),
    ("Kasner.Surface.calibrated", 4),
    ("Kasner.entire", 7),
    ("Kasner.variation", 11),
    ("Kasner.reading", 6),
    ("Kasner.FlatSweep.distinct", 8),
    ("Kasner.Leaf.tangent", 6),
    ("Kasner.Powers.bound", 10),
    ("Kasner.Powers.decreasing", 6),
    ("Kasner.Powers.early_limit", 8),
    ("Kasner.Powers.late_limit", 7),
    ("Kasner.all_times", 10),
    ("Kasner.no_factor", 7),
    ("Kasner.Noise.uniform", 5),
    ("Kasner.Noise.indistinguishable", 8),
    ("Kasner.Noise.controls", 6),
    ("Kasner.Noise.upper", 9),
    ("Kasner.Noise.unavoidable", 7),
    ("Kasner.calibrated_forecast", 11),
    ("Kasner.full", 20),
    ("Intrinsic.sum", 15),
    ("Intrinsic.predictions", 23),
    ("Intrinsic.sectional_value", 1),
    ("Intrinsic.Shift.one_fails", 5),
    ("Intrinsic.Shift.two", 24),
    ("Intrinsic.Precision.digits", 3),
    ("Intrinsic.Precision.isolated", 6),
    ("Intrinsic.Precision.lipschitz", 4),
    ("Intrinsic.Precision.sharp", 25),
    ("Intrinsic.Precision.Lab.identifies", 11),
    ("Intrinsic.Precision.Device.reference", 32),
    ("Intrinsic.Delay.prediction", 13),
    ("Intrinsic.Delay.faithful", 15),
    ("Intrinsic.Delay.obstruction", 32),
    ("Intrinsic.Delay.regular", 5),
    ("Intrinsic.Delay.failure", 34),
    ("Intrinsic.Exchange.Packet.contracts", 11),
    ("Intrinsic.Exchange.multiplex", 9),
    ("Intrinsic.Exchange.Packet.identifies", 14),
    ("Intrinsic.Exchange.Packet.criterion", 33),
    ("Intrinsic.Exchange.Packet.loss_witness", 29),
    ("Intrinsic.Exchange.Packet.integrates", 36),
    ("Intrinsic.Exchange.full", 45),
    ("Intrinsic.Exchange.Packet.diagnostic", 32),
    ("Intrinsic.Exchange.necessary", 32),
    ("Intrinsic.Exchange.Flip.reduced", 23),
    ("Intrinsic.Exchange.Span.implement", 17),
    ("Intrinsic.Exchange.Dilation.defect", 3),
    ("Intrinsic.Exchange.Dilation.criterion", 32),
    ("Intrinsic.Exchange.Dilation.full", 41),
    ("Intrinsic.unique", 4),
    ("Intrinsic.agreement", 32),
    ("Intrinsic.positive", 17),
    ("Intrinsic.covariant", 11),
    ("Intrinsic.exact_scale", 4),
    ("Intrinsic.volume_scale", 1),
    ("Intrinsic.nonunique", 24),
    ("Intrinsic.constant_field", 1),
    ("Intrinsic.scale_free", 7),
    ("Intrinsic.scan_iff", 3),
    ("Intrinsic.two_scans", 3),
    ("Intrinsic.full", 32),
    ("Intrinsic.Torus.matched", 17),
    ("Intrinsic.Tails.iff_finite", 10),
    ("Intrinsic.Spherical.source", 7),
    ("Intrinsic.Spherical.divergent", 22),
    ("Intrinsic.Spherical.flat", 18),
    ("Intrinsic.Transfer.realizes", 3),
    ("Intrinsic.Transfer.over", 28),
    ("Intrinsic.Transfer.faithful", 32),
    ("Intrinsic.Transfer.infinite", 32),
    ("Intrinsic.Transfer.finite_test", 32),
    ("Intrinsic.Exchange.Dilation.witness", 32),
    ("Intrinsic.Exchange.Dilation.transfer_all", 32),
    ("Intrinsic.pair_signal", 2),
    ("Intrinsic.finite_change", 2),
    ("Intrinsic.friedmann", 4),
    ("Intrinsic.Homogeneous.work", 6),
    ("Intrinsic.Homogeneous.sphere", 6),
    ("Intrinsic.FluidPair.counter", 10),
    ("Intrinsic.FluidPair.equations", 2),
    ("Intrinsic.Squashed.geometric", 2),
    ("Intrinsic.Squashed.measured", 32),
    ("Intrinsic.Squashed.example_closed", 32),
    ("Intrinsic.Torus.scales", 11),
    ("Intrinsic.Torus.record", 32),
    ("Intrinsic.Torus.predicts", 32),
    ("Intrinsic.Torus.comparison", 4),
    ("Intrinsic.Torus.elasticity", 3),
    ("Intrinsic.Torus.pos", 4),
    ("Intrinsic.Torus.Closure.meter", 6),
    ("Intrinsic.Torus.Closure.vacuum", 4),
    ("Intrinsic.Torus.Closure.volume", 2),
    ("Intrinsic.Torus.Closure.interior", 1),
    ("Intrinsic.Torus.Closure.input", 31),
    ("Intrinsic.Torus.Closure.minimax", 14),
    ("Intrinsic.Torus.Closure.zero_radius", 4),
    ("Intrinsic.Torus.Closure.sensitivity", 5),
    ("Intrinsic.Operator.decode", 32),
    ("Intrinsic.Operator.Spin.intensity", 17),
    ("Intrinsic.Operator.twelve", 33),
    ("Intrinsic.Operator.Spin.impossible", 26),
    ("Intrinsic.Operator.frame", 31),
    ("Intrinsic.Series.bounds", 7),
    ("Intrinsic.Operator.linked", 15),
    ("Intrinsic.Operator.agreement", 15),
    ("Intrinsic.Operator.nonneg", 13),
    ("Intrinsic.Operator.scatter_nn", 4),
    ("Intrinsic.Operator.converges", 32),
    ("Intrinsic.Operator.sharp_mass", 15),
    ("Intrinsic.Operator.sharp_agrees", 33),
    ("Intrinsic.Operator.unit", 1),
    ("Intrinsic.Operator.integrate", 32),
    ("Intrinsic.Operator.certificate", 32),
    ("Intrinsic.Operator.full", 43),
    ("Intrinsic.Operator.exhaust", 32),
    ("Intrinsic.Operator.possible", 8),
    ("Intrinsic.Series.perturb", 12),
    ("Intrinsic.Operator.ceiling", 6),
    ("Intrinsic.Operator.raw_error", 11),
    ("Intrinsic.Operator.accuracy", 27),
    ("Intrinsic.Operator.control", 1),
    ("Intrinsic.Operator.finite_scan", 32),
    ("Intrinsic.Exchange.Dilation.finite_error", 32),
    ("Intrinsic.Exchange.Dilation.finite_total", 32),
    ("Intrinsic.Exchange.Dilation.protocol", 46),
    ("Intrinsic.Spherical.Jet.actual_values", 4),
    ("Intrinsic.Spherical.measured", 32),
    ("Intrinsic.Spherical.Frame.invariant", 1),
    ("Intrinsic.Spherical.Curve.agreement", 32),
    ("Intrinsic.Spherical.Curve.moving", 36),
    ("Intrinsic.Spherical.Curve.constant", 37),
    ("Intrinsic.Spherical.Jet.radial_pressure", 6),
    ("Intrinsic.Spherical.shell_iff", 2),
    ("Intrinsic.Spherical.obstruction", 3),
    ("Intrinsic.Eight.impossible", 5),
    ("Intrinsic.Eight.error_floor", 5),
    ("Intrinsic.Star.Body.dominant", 1),
    ("Intrinsic.Star.Body.interior", 8),
    ("Intrinsic.Star.Body.exterior", 6),
    ("Intrinsic.Star.Body.inside_valid", 1),
    ("Intrinsic.Star.Body.outside_valid", 2),
    ("Intrinsic.Star.Body.surface", 1),
    ("Intrinsic.Star.Body.sphere_mass", 2),
    ("Intrinsic.Star.Body.weighted", 1),
    ("Intrinsic.Star.Body.overcounts", 5),
    ("Intrinsic.Star.Body.readout", 12),
    ("Intrinsic.Star.Body.precise", 14),
    ("Intrinsic.Star.Body.exterior_price", 9),
    ("Intrinsic.Star.Body.covariance", 2),
    ("Intrinsic.Star.Body.observable", 19),
    ("Intrinsic.Star.Body.finite", 12),
    ("Intrinsic.Spherical.Leaves.slicing", 2),
    ("Intrinsic.Spherical.Leaves.distinct", 27),
    ("Intrinsic.Spherical.Leaves.field", 2),
    ("Intrinsic.Balls.Cone.fraction_fan", 26),
    ("Intrinsic.Balls.Cone.minimax", 33),
    ("Intrinsic.Balls.Cone.stability", 32),
    ("Intrinsic.Balls.Cone.optimum_iff", 32),
    ("Intrinsic.Star.Twins.impossible", 5),
    ("Intrinsic.Star.Twins.resolve", 20),
    ("Intrinsic.Star.Distant.failure", 24),
    ("Intrinsic.Star.Box.minimax", 27),
    ("Intrinsic.Spherical.Tidal.boost", 1),
    ("Intrinsic.Spherical.Tidal.spread_eq", 9),
    ("Intrinsic.Spherical.Tidal.exact_mass", 10),
    ("Intrinsic.Spherical.Tidal.Probe.read", 32),
    ("Intrinsic.Spherical.Tidal.across", 12),
    ("Intrinsic.Spherical.Tidal.recovered", 37),
    ("Intrinsic.Spherical.Body.Line.radial", 6),
    ("Intrinsic.Spherical.Body.Line.temporal", 6),
    ("Intrinsic.Spherical.Body.Line.nonnegative", 2),
    ("Intrinsic.Spherical.Body.Line.decoded", 36),
    ("Intrinsic.Spherical.Body.Line.integrable", 13),
    ("Intrinsic.Spherical.Body.Line.total", 14),
    ("Intrinsic.Spherical.Body.Line.tested", 32),
    ("Intrinsic.Spherical.Body.Line.compare", 18),
    ("Intrinsic.Spherical.Body.Line.detects", 17),
    ("Intrinsic.Spherical.Body.Model.witness", 19),
    ("Intrinsic.Spherical.Body.Model.conserved", 20),
    ("Intrinsic.Spherical.Body.Model.whole", 53),
    ("Intrinsic.Spherical.Radio.one_gain", 44),
    ("Intrinsic.Spherical.Radio.scale", 32),
    ("Intrinsic.Spherical.Radio.reference_test", 32),
    ("Intrinsic.Spherical.Dust.geometry", 3),
    ("Intrinsic.Spherical.Dust.dt_H", 9),
    ("Intrinsic.Spherical.Dust.strain", 10),
    ("Intrinsic.Spherical.Dust.matter", 11),
    ("Intrinsic.Spherical.Dust.nonempty", 4),
    ("Intrinsic.Spherical.Dust.active", 27),
    ("Intrinsic.Spherical.Dust.net", 41),
    ("Intrinsic.Spherical.Dust.local_scales", 12),
    ("Intrinsic.Spherical.Dust.unbounded", 2),
    ("Intrinsic.Spherical.Dust.observed", 87),
    ("Intrinsic.Spherical.Dust.trade", 32),
    ("Intrinsic.Spherical.Dust.recovered", 55),
    ("Intrinsic.Spherical.Dust.moving", 8),
    ("Reaction.Meter.nonneg", 5),
    ("Reaction.Pauli.positive", 2),
    ("Reaction.Pauli.second", 6),
    ("Reaction.Pauli.all", 18),
    ("Reaction.Pauli.contrast", 18),
    ("Reaction.Pauli.common", 26),
    ("Reaction.Pauli.local_drift", 26),
    ("Reaction.mixed", 20),
    ("Reaction.ambiguous", 21),
    ("Reaction.stress_noise", 21),
    ("Reaction.Sample.axes", 9),
    ("Reaction.partition", 23),
    ("Reaction.limit_channel", 24),
    ("Reaction.local_total", 16),
    ("Reaction.extract", 16),
    ("Reaction.exact_reference", 16),
    ("Reaction.balanced_signal", 14),
    ("Reaction.comparison", 24),
    ("Reaction.bridge", 21),
    ("Reaction.transport", 25),
    ("Reaction.two_levels", 22),
    ("Reaction.fixed", 22),
    ("Reaction.Flow.isolated", 2),
    ("Reaction.Cell.virtual", 1),
    ("Reaction.Cell.device_work", 7),
    ("Reaction.Cell.sourceD", 10),
    ("Reaction.Cell.regular", 1),
    ("Reaction.Cell.history", 5),
    ("Reaction.Cell.constraintD", 13),
    ("Reaction.Cell.local_solution", 26),
    ("Reaction.Cell.compliant", 6),
    ("Reaction.determined", 4),
    ("Reaction.Cell.reconstruction", 19),
    ("Reaction.Cell.causal", 1),
    ("Reaction.Cell.record_eq", 16),
    ("Reaction.Cell.Family.past", 26),
    ("Reaction.Cell.Family.full", 26),
    ("Reaction.Cell.Family.chain", 26),
    ("Reaction.Cell.Family.rank_law", 26),
    ("Reaction.Cell.antipodes", 12),
    ("Reaction.Cell.realize_blind", 26),
    ("Reaction.Cell.iff_test", 26),
    ("Reaction.Cell.Twin.witnesses", 26),
    ("Reaction.Cell.Twin.radiation", 4),
    ("Reaction.Cell.split_energy", 9),
    ("Reaction.Cell.Family.branch", 26),
    ("Reaction.Cell.Family.law3", 26),
    ("Reaction.Cell.superposed", 21),
    ("Reaction.Cell.Family.work", 12),
    ("Reaction.Cell.energyD", 21),
    ("Reaction.Cell.periods", 2),
    ("Reaction.Cell.Ensemble.solutions", 26),
    ("Reaction.Cell.Ensemble.progression", 26),
    ("Reaction.Cell.Ensemble.gap", 26),
    ("Reaction.Cell.Ensemble.minimax", 26),
    ("Reaction.Release.exchange", 11),
    ("Reaction.Release.continuity", 11),
    ("Reaction.Release.coupled", 26),
    ("Reaction.Release.active", 26),
    ("Reaction.Release.pressure_work", 10),
    ("Reaction.Release.equal", 19),
    ("Reaction.Release.faithful", 21),
    ("Reaction.Release.failure", 26),
    ("Reaction.Release.finite_memory", 18),
    ("Reaction.Release.hidden", 22),
    ("Reaction.Closed.active", 10),
    ("Reaction.Closed.required", 2),
    ("Reaction.Closed.invisible", 26),
    ("Reaction.Closed.energy", 26),
    ("Reaction.Closed.nonconservation", 26),
    ("Reaction.Closed.Event.iff_equal", 26),
    ("Reaction.Closed.Event.distinct", 26),
    ("Reaction.Closed.coexist", 26),
    ("Reaction.Closed.Orbit.so", 26),
    ("Reaction.Closed.Orbit.longitudinal", 26),
    ("Reaction.Closed.Orbit.noise", 26),
    ("Reaction.Closed.normal_jet", 1),
    ("Reaction.Closed.Orbit.affine", 26),
    ("Reaction.Closed.Orbit.solved", 26),
    ("Reaction.Closed.Orbit.from_information", 26),
    ("Reaction.Closed.Orbit.strict", 8),
    ("Reaction.Closed.Orbit.exactly", 26),
    ("Reaction.Closed.Orbit.static", 26),
    ("Reaction.Closed.Orbit.work", 26),
    ("Reaction.Closed.Orbit.change", 26),
    ("Reaction.Material.Medium.recovered", 26),
    ("Reaction.Pulse.equations", 10),
    ("Reaction.Pulse.pressure_source", 21),
    ("Reaction.Pulse.temporal", 2),
    ("Reaction.Pulse.radial_acc", 2),
    ("Reaction.Pulse.obstruction", 10),
    ("Reaction.Pulse.prediction", 26),
    ("Reaction.Pulse.different", 26),
    ("Reaction.Pulse.constant", 26),
    ("Reaction.Joint.polynomial", 8),
    ("Reaction.Joint.extracted", 13),
    ("Reaction.Joint.full", 10),
    ("Reaction.Joint.measured", 15),
    ("Reaction.Joint.decoupled", 17),
    ("Reaction.Joint.drift", 14),
    ("Reaction.Joint.conservation", 16),
    ("Reaction.Joint.scan", 26),
    ("Reaction.Joint.unitary", 26),
    ("Reaction.Coherent.Motion.skew", 2),
    ("Reaction.Coherent.Motion.isometry", 8),
    ("Reaction.Coherent.Motion.onto", 11),
    ("Reaction.Coherent.history", 23),
    ("Reaction.Coherent.Motion.closed_system", 26),
    ("Reaction.Coherent.value", 21),
    ("Reaction.Coherent.Motion.calibrated", 26),
    ("Reaction.Coherent.Motion.stationary", 26),
    ("Reaction.Coherent.Motion.chart", 4),
    ("Reaction.Coherent.Motion.point", 13),
    ("Reaction.Coherent.Motion.fixed", 14),
    ("Reaction.Kick.recoil", 6),
    ("Reaction.Kick.invisible", 11),
    ("Reaction.Kick.complete", 26),
    ("Reaction.Kick.measured", 26),
    ("Reaction.Kick.first_price", 5),
    ("Reaction.Kick.source_to_geometry", 6),
    ("Reaction.Copies.exact_loss", 13),
    ("Reaction.Copies.Instrument.limit", 24),
    ("Reaction.Copies.realized", 22),
    ("Reaction.Copies.density_bound", 25),
    ("Reaction.Copies.obstruction", 17),
    ("Reaction.Material.interior", 17),
    ("Reaction.Material.binding", 9),
    ("Reaction.Material.measured", 26),
    ("Reaction.Material.material", 7),
    ("Reaction.Cloud.field", 16),
    ("Reaction.Cloud.finite", 26),
    ("Reaction.Cloud.conservation", 4),
    ("Reaction.Cloud.nontrivial", 5),
    ("Reaction.Cloud.unbounded", 3),
    ("Reaction.Cloud.internal", 26),
    ("Reaction.Cloud.external", 26),
    ("Reaction.Cloud.separation", 19),
    ("Reaction.Tail.Profile.active", 20),
    ("Reaction.Tail.Profile.match_source", 12),
    ("Reaction.Tail.extended", 11),
    ("Reaction.Tail.Profile.read", 26),
    ("Reaction.Tail.Profile.spacings", 12),
    ("Reaction.Tail.Profile.weighted", 26),
    ("Reaction.Tail.Profile.iff_weighted", 26),
    ("Reaction.Tail.Profile.raw", 26),
    ("Reaction.Tail.comparison", 26),
    ("Reaction.Support.source", 26),
    ("Reaction.Support.string", 26),
    ("Reaction.Support.cancel", 26),
    ("Reaction.Support.whole", 26),
    ("Reaction.Support.balanced", 26),
    ("Reaction.Support.cannot_extend", 26),
    ("Reaction.Spectrum.Path.same", 26),
    ("Reaction.Spectrum.Path.recover", 26),
    ("Reaction.Spectrum.Path.transport", 26),
    ("Reaction.Spectrum.Path.comparison", 6),
    ("Reaction.Spectrum.Path.ratio", 26),
    ("Reaction.Spectrum.Path.rigid", 26),
    ("Reaction.Spectrum.Path.power", 26),
    ("Reaction.Spectrum.Path.einstein", 26),
    ("Reaction.Spectrum.smooth_speed", 2),
    ("Reaction.Spectrum.pressure", 12),
    ("Reaction.Spectrum.Radius.exist", 5),
    ("Reaction.Spectrum.Radius.unique", 6),
    ("Reaction.Spectrum.Radius.smooth", 3),
    ("Reaction.Spectrum.Radius.paired", 15),
    ("Reaction.Spectrum.Radius.measured", 26),
    ("Reaction.Spectrum.Radius.agreement", 14),
    ("Reaction.Spectrum.Radius.smooth_test", 15),
    ("Reaction.Spectrum.Radius.equal_jets", 18),
    ("Reaction.Spectrum.full", 16),
    ("Reaction.Spectrum.available", 12),
    ("Reaction.Spectrum.Radius.all_scores", 19),
    ("Reaction.Spectrum.Radius.equality", 22),
    ("Reaction.Spectrum.Radius.distinct", 26),
    ("Reaction.Spectrum.remove_spin", 2),
    ("Reaction.Spectrum.threshold_noise", 3),
    ("Reaction.Spectrum.loss", 7),
    ("Reaction.Spectrum.Radius.energy_gap", 26),
    ("Reaction.Spectrum.Radius.contrasts", 26),
    ("Reaction.Spectrum.Radius.no_future_reader", 26),
    ("Reaction.Spectrum.Radius.coefficient_fails", 26),
    ("Reaction.Spectrum.Radius.coupled", 26),
    ("Reaction.Spectrum.Radius.levels", 26),
    ("Reaction.Spectrum.Radius.deterministic", 25),
    ("Reaction.Spectrum.Radius.counterexample", 26),
)
BLOB = f"https://github.com/beiyu252/papers/blob/{PROOF_REVISION}/symmetry-order/verification/"
INDEX_LINK = re.compile(
    r"\[\x60([^\x60\]]+)\x60\]\((formal/SymmetryOrder(?:/[\w]+)*\.lean)#L(\d+)\)"
)
SOURCE = re.compile(r"formal/SymmetryOrder(?:/[\w]+)*\.lean#L\d+")
FORMULA = re.compile(r"\$\$[\s\S]*?\$\$|\$[^$\n]+\$")
TAGS = [str(i) for i in range(1, 878)]
FIGURES = (
    "split",
    "threshold",
    "errors",
    "tail",
    "closed",
    "analyzer",
    "kinetic",
    "cycle",
    "rate",
    "gate",
    "shear",
    "sweep",
    "spinrate",
    "profiles",
    "minimized",
    "axes",
    "transfer",
    "visits",
    "directional-branch",
    "directional-cascade",
    "directional-frame",
    "directional-quantum",
    "directional-scans",
    "directional-pair",
    "directional-zero",
    "directional-static",
    "directional-temporal",
    "size",
    "kasner-graphs",
    "kasner-time",
    "kasner-precision",
    "intrinsic-errors",
    "intrinsic-nested",
    "intrinsic-star",
    "intrinsic-caps",
    "intrinsic-probes",
    "intrinsic-dust",
    "reaction-balances",
    "reaction-twins",
    "reaction-events",
    "reaction-delayed",
    "reaction-sphere",
    "reaction-pulse",
    "reaction-quantum",
    "reaction-tails",
    "reaction-sector",
)


CONTROL_FIGURES = ("range", "clocks", "gains", "fork", "shear")
CONTROL_THEOREMS = (
    (  # H.1
        "Bench.gains",
        "Bench.decode",
        "Bench.first",
        "Bench.covariance",
    ),
    (  # H.2
        "Source.contact",
        "Contact.reduction",
        "Contact.local_bound",
        "Rail.unbounded",
    ),
    (  # H.3
        "Chart.budget",
        "Wire.barrier",
        "Wire.screen",
        "Windows.simultaneous",
        "Windows.interchange",
    ),
    (  # H.4
        "Cone.back",
        "Cone.Relay.precise",
        "Cone.Relay.price",
        "Rail.Optical.criterion",
    ),
    (  # H.5
        "Cone.EndChart.cauchy",
        "Cone.Signals.exact_cut",
        "Cone.Signals.strength",
        "Cone.Signals.conservation",
    ),
    (  # H.6
        "Rail.populations",
        "Rail.Optical.exact_profile",
        "Rail.Exchanges.terminal",
        "Rail.erased",
        "Rail.record",
    ),
    (  # H.7
        "Matched.matched",
        "Throat.all_cells",
        "Throat.terminal",
        "Throat.obstruction",
        "Throat.Plain.comparison",
    ),
    (  # H.8
        "Tag.exact_gain",
        "Tag.Run.overlap",
        "Tag.Plate.persistent",
        "Tag.Plate.coincidence",
        "Tag.Reading.iff_transfer",
    ),
    (  # H.9
        "Tag.Sphere.calibrate",
        "Tag.Sphere.forecast",
        "Tag.Sphere.rigid",
        "Tag.Sphere.work",
        "Cone.Recorder.round",
    ),
    (  # H.10
        "Fork.Direction.match_field",
        "Fork.Direction.margin",
        "Fork.Direction.active",
        "Fork.merge",
        "Fork.no_history",
    ),
    (  # H.11
        "Fork.obstruction",
        "Fork.rough",
        "Tag.Sphere.strength",
        "Tag.Sphere.history",
        "Tag.Sphere.same_time",
    ),
    (  # H.12
        "Rulers.Rule.virtual",
        "Rulers.Periods.work",
        "Rulers.Periods.einstein",
        "Rulers.Launch.solve",
        "Rulers.Periods.history",
    ),
    (  # H.13
        "Rulers.Periods.forecast",
        "Rulers.Periods.power",
        "Rulers.Launch.triaxial",
        "Rulers.Launch.unequal",
        "Rulers.Periods.calibrator",
    ),
    (  # H.14
        "Cone.Recorder.actual",
        "Cone.Recorder.all_directions",
        "Cone.Recorder.fixed_label",
        "Cone.Recorder.static",
    ),
    (  # H.15
        "Rulers.Survey.scan",
        "Rulers.Survey.finite",
        "Rulers.Boundary.cylinder_test",
        "Rulers.Boundary.torus_test",
        "Rulers.Periods.separate",
    ),
    (  # H.16
    ),
)
CONTROL_BLOB = BLOB.replace(PROOF_REVISION, CONTROL_PROOF_REVISION)


def controller_targets() -> dict[str, str]:
    """Bind each named Appendix H citation to the separate 595-row proof index."""
    index = (ROOT / "CONTROL.proofs.md").read_text(encoding="utf-8")
    pairs = re.findall(r"\[\x60([^\x60\]]+)\x60\]\((\w+\.lean#L\d+)\)", index)
    if len(pairs) != 595 or len(dict(pairs)) != 595 or len({t for _, t in pairs}) != 595:
        raise ValueError("Incomplete or ambiguous controller theorem index")
    return {key: CONTROL_BLOB + target for key, target in pairs}


def check_control_page(
    n: int, page: str, urls: list[str], destinations: dict[str, str]
) -> None:
    """Reject a valid but unrelated cited theorem, even if both languages agree."""
    if not 1 <= n <= len(CONTROL_THEOREMS) or not re.search(rf"^### H\.{n}　", page, re.M):
        raise ValueError("Incorrect Appendix H section")
    expected = [destinations.get(key) for key in CONTROL_THEOREMS[n - 1]]
    if urls != expected:
        raise ValueError(f"Misdirected Appendix H proof in H.{n}")
    if n == 16:
        normalized = page.replace(",", "")
        for count in (595, 773, 18533, 12781, 105, 3909, 1630, 6282):
            if not re.search(rf"(?<!\d){count}(?!\d)", normalized):
                raise ValueError(f"Missing Appendix H verification count {count}")


CIRCUIT_FIGURES = (
    "network-pointer", "network-noise", "network-merger", "network-decoder",
    "network-work", "network-tails", "calibration-phase", "calibration-scan",
    "calibration-power", "calibration-shear", "calibration-slice",
)
CIRCUIT_THEOREMS = (
    (  # I.1
        "Moving.Hybrid.sum",
        "Moving.Hybrid.gain",
        "Moving.Hybrid.split",
        "Moving.Hybrid.Family.weighted",
    ),
    (  # I.2
        "Pointer.Meter.coherent",
        "Pointer.Meter.normal",
        "Pointer.Trials.visibility",
        "Pointer.Trials.residual",
        "Pointer.Trials.bound",
    ),
    (  # I.3
        "Elastic.series",
        "Elastic.reverse",
        "Elastic.dispersion",
        "Elastic.local_rate",
        "Elastic.Edge.sharp",
    ),
    (  # I.4
        "Pointer.Endpoint.calibration",
        "Pointer.Endpoint.angle",
        "Pointer.Endpoint.jump",
        "Pointer.Endpoint.failure",
        "Elastic.Edge.failure",
    ),
    (  # I.5
        "Network.Layout.wellFounded",
        "Network.Layout.coverage_iff",
        "Network.Layout.bound",
        "Network.Layout.witnessed",
    ),
    (  # I.6
        "Network.Array.reverse",
        "Network.Layer.pass",
        "Network.Array.two_scans",
        "Network.Array.stable_cut",
    ),
    (  # I.7
        "Network.Array.strength",
        "Network.Array.direct",
        "Network.Array.bijective",
        "Network.Array.interchange",
        "Network.Array.conservation",
    ),
    (  # I.8
        "Elastic.Response.equivalence",
        "Elastic.Medium.control",
        "Material.Timeline.gravitational",
        "Material.Wiring.use",
        "Elastic.Machine.history",
    ),
    (  # I.9
        "Lattice.fixed",
        "Lattice.portion",
        "Lattice.saturated",
        "Lattice.sonic",
        "Lattice.prepared",
    ),
    (  # I.10
        "Lattice.explosion",
        "Lattice.each_cell",
        "Lattice.flash_limit",
        "Lattice.nonuniform",
        "Lattice.Tube.combined",
    ),
    (  # I.11
        "Moving.Meridian.explicit",
        "Moving.LineField.local_phase",
        "Moving.Carriers.velocity",
        "Moving.Carriers.speed",
        "Moving.Carriers.no_entry",
    ),
    (  # I.12
        "Moving.smooth_pair",
        "Moving.germ",
        "Moving.geometric",
        "Moving.loss",
        "Moving.Matter.coupled",
    ),
    (  # I.13
        "Moving.Drive.shift",
        "Moving.Drive.bound",
        "Moving.Carriers.identifies",
        "Moving.Drive.compare",
        "Moving.Drive.same",
    ),
    (  # I.14
        "Moving.Rig.strength",
        "Moving.Hybrid.Family.track",
        "Moving.Hybrid.Family.inversion",
        "Moving.Hybrid.Family.determines",
        "Moving.Hybrid.Family.conservation",
    ),
    (  # I.15
        "Moving.Instrument.actual",
        "Moving.Instrument.passage",
        "Moving.Instrument.distinct",
        "Moving.Instrument.held",
        "Moving.Instrument.complete",
    ),
    (  # I.16
        "Network.Resolution.best",
        "Network.Resolution.pythagoras",
        "Network.Port.exact",
        "Network.Port.iff_value",
        "Moving.Hybrid.Meter.two",
    ),
    (  # I.17
        "Network.Decoder.transmit",
        "Network.Decoder.exact_source",
        "Network.Decoder.identity",
        "Moving.Hybrid.Meter.error",
        "Moving.Instrument.excess",
    ),
    (  # I.18
        "Network.Port.smaller",
        "Network.Decoder.any",
        "Network.Decoder.sharp",
        "Network.Decoder.source_interval",
    ),
    (  # I.19
        "Force.Needle.slope",
        "Force.Needle.offset",
        "Force.Needle.vector",
        "Force.Standard.test",
        "Force.Standard.calibration",
    ),
    (  # I.20
        "Force.Stroke.difference",
        "Force.Stroke.independent",
        "Force.Needle.absolute",
        "Force.Needle.reference_matters",
        "Force.Assay.unchanged",
    ),
    (  # I.21
        "Force.Optics.read",
        "Force.Plate.value",
        "Moving.Hybrid.Meter.actual",
        "Moving.Hybrid.Survey.static",
        "Moving.Hybrid.Survey.motion",
    ),
    (  # I.22
        "Force.Plate.convergence",
        "Moving.Reading.scan",
        "Moving.Instrument.conclusion",
        "Moving.Population.exact_count",
        "Moving.Population.coexist",
    ),
    (  # I.23
    ),
    (  # J.1
        "Calibration.identity",
        "Calibration.change",
        "Calibration.persistent",
        "Calibration.turns",
        "Calibration.Reference.area",
    ),
    (  # J.2
        "Calibration.Reference.positive",
        "Calibration.Reference.stable",
        "Calibration.Standards.outputs",
        "Calibration.Standards.conserved",
        "Calibration.Standards.physical",
    ),
    (  # J.3
        "Calibration.Closing.approaching",
        "Calibration.Closing.obstruction",
        "Calibration.Closing.comparison",
        "Calibration.Closing.instability",
    ),
    (  # J.4
        "Calibration.PairSource.information",
        "Calibration.Trial.conserved",
        "Calibration.Trial.universal",
        "Calibration.Standards.complete",
        "Calibration.Trial.transports",
    ),
    (  # J.5
        "Calibration.Sampling.Detector.truncate",
        "Calibration.Sampling.stable",
        "Calibration.Sampling.necessary",
        "Calibration.Sampling.criterion",
    ),
    (  # J.6
        "Calibration.Sampling.atomic",
        "Calibration.Sampling.uniform",
        "Calibration.Sampling.transport",
        "Calibration.Sampling.lost",
        "Calibration.Sampling.equivalent",
    ),
    (  # J.7
        "Calibration.Trial.off",
        "Calibration.Trial.retained",
        "Calibration.Trial.from_one",
        "Calibration.Trial.precision",
        "Calibration.Trial.impossible_flash",
    ),
    (  # J.8
        "Calibration.Scale.measured",
        "Calibration.Scale.offset",
        "Calibration.Scale.selects",
        "Calibration.Scale.absolute",
        "Calibration.Scale.independent",
    ),
    (  # J.9
        "Calibration.Pilot.actual",
        "Calibration.Pilot.live",
        "Calibration.Pilot.read",
        "Calibration.Pilot.test",
        "Calibration.Pilot.residual",
    ),
    (  # J.10
        "Calibration.Patch.value",
        "Calibration.Patch.unique",
        "Calibration.Patch.dominates",
        "Calibration.Patch.silent",
        "Calibration.Patch.bounds",
    ),
    (  # J.11
        "Calibration.Trial.transports",
        "Calibration.Trial.law",
        "Calibration.Trial.change_sq",
        "Calibration.Pilot.calibrated",
        "Calibration.Pilot.source",
    ),
    (  # J.12
        "Calibration.Frame.correct",
        "Calibration.Frame.fixed",
        "Calibration.Frame.rest",
        "Calibration.Frame.directional",
        "Calibration.Frame.static",
    ),
    (  # J.13
        "Calibration.Patch.charged",
        "Calibration.Patch.finite",
        "Calibration.Patch.zero",
        "Calibration.Frame.predict",
        "Calibration.Frame.conserved",
    ),
    (  # J.14
        "Calibration.Frame.geometric",
        "Calibration.Frame.control",
        "Calibration.Frame.predict",
        "Calibration.Frame.conserved",
        "Calibration.Pilot.static",
    ),
    (  # J.15
        "Calibration.Trial.standardizes",
        "Calibration.Trial.pressure_value",
        "Calibration.Round.energy",
        "Calibration.Round.mechanical",
        "Calibration.Round.growth",
    ),
    (  # J.16
        "Calibration.Closed.energy",
        "Calibration.Closed.conserved",
        "Calibration.Closed.vacuum",
        "Calibration.Closed.unmarked",
        "Calibration.Tensor.fixed_radius",
    ),
    (  # J.17
        "Calibration.Expansion.Index.field",
        "Calibration.Tensor.expanding",
        "Calibration.Expansion.Index.common_band",
        "Calibration.Expansion.three",
        "Calibration.Expansion.impossible",
    ),
    (  # J.18
        "Calibration.Biaxial.proper",
        "Calibration.Biaxial.Mix.longitudinal",
        "Calibration.Biaxial.Mix.loaded",
        "Calibration.Biaxial.Mix.dominant",
        "Calibration.Biaxial.Mix.pressure_work",
    ),
    (  # J.19
        "Calibration.Biaxial.Mix.einstein",
        "Calibration.Tensor.gravity",
        "Calibration.Tensor.shearing",
        "Calibration.Biaxial.Mix.actual",
        "Calibration.Tensor.calibrated",
    ),
    (  # J.20
        "Calibration.Biaxial.Mix.matched",
        "Calibration.Biaxial.Mix.faithful",
        "Calibration.Biaxial.Mix.slope_work",
        "Calibration.Tensor.realized",
        "Calibration.Tensor.fails",
    ),
    (  # J.21
        "Calibration.Biaxial.Mix.response",
        "Calibration.Biaxial.Mix.rate",
        "Calibration.Biaxial.independent",
        "Calibration.Biaxial.speeds",
    ),
    (  # J.22
        "Calibration.Tilt.global",
        "Calibration.Tilt.projection",
        "Calibration.Tilt.bending",
        "Calibration.Tilt.gauss",
        "Calibration.Tensor.projection",
    ),
    (  # J.23
        "Calibration.Tilt.range",
        "Calibration.Tilt.obstruction",
        "Calibration.Tilt.discrepancy",
        "Calibration.Tilt.compensated",
        "Calibration.Tensor.separated",
    ),
    (  # J.24
        "Calibration.Standards.physical",
        "Calibration.Frame.conserved",
        "Calibration.Frame.control",
        "Calibration.Tensor.fails",
        "Calibration.Tilt.obstruction",
    ),
    (  # J.25
    ),
)


def circuit_targets() -> dict[str, str]:
    """Resolve I and J against disjoint proof snapshots and both theorem indices."""
    out = {}
    for book, revision, size in (
        ("NETWORK", NETWORK_PROOF_REVISION, 745),
        ("CALIBRATION", CALIBRATION_PROOF_REVISION, 313),
    ):
        index = (ROOT / (book + ".proofs.md")).read_text(encoding="utf-8")
        pairs = re.findall(r"\[\x60([^\x60\]]+)\x60\]\((\w+\.lean#L\d+)\)", index)
        if len(pairs) != size or len(dict(pairs)) != size or len({p for _, p in pairs}) != size:
            raise ValueError(f"Incomplete {book} theorem index")
        for key, target in pairs:
            if key in out or key.startswith("Calibration.") != (book == "CALIBRATION"):
                raise ValueError("Overlapping proof indices")
            out[key] = BLOB.replace(PROOF_REVISION, revision) + target
    return out


def check_circuit_page(n: int, page: str, urls: list[str], targets: dict[str, str]) -> None:
    """Test every reference even if the two languages use identical wrong links."""
    label = "I." + str(n) if n <= 23 else "J." + str(n - 23)
    if not 1 <= n <= len(CIRCUIT_THEOREMS) or not re.search(
        rf"^### {re.escape(label)}　", page, re.M
    ):
        raise ValueError("Incorrect appendix heading " + label)
    if urls != [targets.get(k) for k in CIRCUIT_THEOREMS[n - 1]]:
        raise ValueError("Misdirected theorem reference in " + label)
    numbers = {
        23: (72, 745, 42, 815, 21052, 143, 10611, 4949, 41),
        48: (71, 313, 39, 854, 22148, 15143, 97, 3104, 4671, 83, 10, 370, 1058),
    }
    prose = re.sub(r"\]\([^)]*\)", "]", page).replace(",", "")
    for k in numbers.get(n, ()):
        if not re.search(rf"(?<!\d){k}(?!\d)", prose):
            raise ValueError(f"Missing verification count {k} in {label}")


FILES = {
    f"paper{lang}.{ext}" for lang in ("", ".en") for ext in ("md", "pdf", "typ")
} | {f"figures/{name}.svg" for name in FIGURES} | {
    f"verification/control-{name}.svg" for name in CONTROL_FIGURES
} | {f"verification/{name}.svg" for name in CIRCUIT_FIGURES}
CLAIMS = [
    "Theorem 1",
    "Theorem 2",
    "Lemma 1",
    "Theorem 3",
    "Theorem 4",
    "Proposition 5",
    "Proposition 6",
    *(f"Theorem {i}" for i in range(7, 14)),
    "Proposition 14",
    *(f"Theorem {i}" for i in range(15, 21)),
    "Proposition 21",
    "Theorem 22",
    "Theorem 23",
    "Proposition 24",
    *(f"Theorem {i}" for i in range(25, 29)),
    "Proposition 29",
    "Theorem 30",
    "Theorem 31",
    "Proposition 32",
    "Theorem 33",
    "Theorem 34",
    "Theorem 35",
    "Theorem 36",
    "Proposition 37",
    "Theorem 38",
    "Theorem 39",
    "Proposition 40",
    "Theorem 41",
    "Theorem 42",
    "Theorem 43",
    "Theorem 44",
    "Theorem 45",
    "Theorem 46",
    "Theorem 47",
    "Theorem 48",
    "Theorem 49",
    "Theorem 50",
    "Theorem 51",
    *(f"Theorem {i}" for i in range(52, 301)),
]


@dataclass(frozen=True)
class EditionStats:
    inline: int
    displays: int
    citations: int
    sources: int
    rows: int


def numbered_labels(text: str) -> list[str]:
    english = {"定理": "Theorem", "引理": "Lemma", "命题": "Proposition"}
    return [
        f"{english.get(kind, kind)} {n}"
        for kind, n in re.findall(
            r"^\*\*(定理|引理|命题|Theorem|Lemma|Proposition) (\d+)", text, re.M
        )
    ]


def index_rows(text: str) -> list[tuple[str, list[tuple[str, str, str]]]]:
    """Preserve row boundaries and link order, including repeated references."""
    rows = []
    labels = set()
    for line in text.splitlines():
        if not line.startswith("| "):
            continue
        parts = [v.strip() for v in line.strip("|").split("|")]
        if parts[0] in ("---", "正文", "Paper"):
            continue
        if len(parts) != 3 or not all(parts) or parts[0] in labels:
            raise ValueError(f"Malformed or repeated proof row {parts[0]}")
        links = INDEX_LINK.findall(parts[2])
        if not links or parts[2] != "<br>".join(
            m[0] for m in INDEX_LINK.finditer(parts[2])
        ):
            raise ValueError(f"Malformed proof links for {parts[0]}")
        rows.append((parts[0], links))
        labels.add(parts[0])
    return rows


def paired_index(zh: str, en: str) -> tuple[int, set[str]]:
    """Chinese links are checked against kernel-replayed owners by check_lean.py."""
    a, b = index_rows(zh), index_rows(en)
    if len(a) != 2219 or len(b) != len(a):
        raise ValueError("Incomplete bilingual proof index")
    targets = set()
    for (key, left), (tag, right) in zip(a, b):
        if left != right:
            raise ValueError(f"Different proof references for {key} and {tag}")
        translated = (
            key.replace("定理 ", "Theorem ")
            .replace("引理 ", "Lemma ")
            .replace("命题 ", "Proposition ")
        )
        if match := re.fullmatch(r"式（(\d+)）", key):
            translated = f"Eq. ({match[1]})"
        if translated != key and tag != translated:
            raise ValueError(f"Incorrect English label for {key}")
        targets.update(f"{path}#L{line}" for _, path, line in left)
    return len(a), targets


def appendix(text: str) -> tuple[list[tuple[str, str, str]], list[str]]:
    """Read six estimators, the proper energy ratio and two logarithmic integrals."""
    part = re.search(r"^### A\.1[^\n]*\n(.*?)^### A\.3", text, re.M | re.S)
    if not part:
        raise ValueError("Missing Appendix A.1–A.2")
    rows = re.findall(r"^\| ([\d ]+) \| ([0-9.]+) \| ([0-9.]+) \|$", part[1], re.M)
    values = re.findall(r"\\simeq([0-9]+\.[0-9]+)", part[1])
    if len(rows) != 3 or len(values) != 3:
        raise ValueError("Expected exactly nine numerical values in Appendix A")
    return rows, values


def source_locations(
    md: str, allowed: set[str], extra: set[str] | None = None
) -> list[str]:
    urls = re.findall(r"\]\(([^)\s]+\.lean#L[^)\s]*)\)", md)
    if len(urls) != md.count(".lean#L"):
        raise ValueError("Malformed paper source link")
    for url in urls:
        if extra is not None and url in extra:
            continue
        if not url.startswith(BLOB) or url.removeprefix(BLOB) not in allowed:
            raise ValueError(f"Unindexed or unpinned paper source link {url}")
    return urls


def check_run_links(article: str, trace: str, source: str) -> None:
    """Match a line to the requested root and the actual path count."""
    root = "https://github.com/beiyu252/papers/blob/"
    archive = f"{root}{RUN_REVISION}/symmetry-order/verification/"
    lines = trace.splitlines()
    positions = {}
    for i, line in enumerate(lines, 1):
        if line and not line.startswith("  "):
            positions[line] = i if line not in positions else None
    expected = []
    for theorem, size in TRACE_ROOTS:
        name = theorem if "." in theorem else "Radial.EinsteinInput." + theorem
        number = positions.get(name)
        if number is None:
            raise ValueError(f"Ambiguous or absent path root {name}")
        count = 0
        for j in range(number, len(lines)):
            if not lines[j].startswith("  -> "):
                break
            count += 1
        if count != size:
            raise ValueError(f"Wrong path count for {name}")
        expected.append(f"{archive}PATHS.txt#L{number}")
    found = re.findall(r'https://[^"\s)]+/PATHS\.txt#L\d+', article)
    if found != expected or article.count("PATHS.txt") != len(expected):
        raise ValueError(f"{source} unpinned or misdirected dependency paths")
    # Each new appendix pointer also prints a count next to the theorem.
    for (theorem, size), url in zip(TRACE_ROOTS, expected):
        if theorem.startswith(("Directional.", "Kasner.", "Intrinsic.", "Reaction.")):
            labels = (f"{size} 条路径", f"{size} paths")
            if source == "Markdown":
                anchored = any(f"[{s}]({url})" in article for s in labels)
            else:
                anchored = any(f'#link("{url}")[{s}]' in article for s in labels)
            if not anchored:
                raise ValueError(f"Incorrect printed path count for {theorem}")
    for name in (
        "RESULTS.txt",
        "MOVING.txt",
        "REVIEW.txt",
        "PREDICTION.txt",
        "RATE.txt",
        "SHARP.txt",
        "DIRECTIONAL.txt",
        "KASNER.txt",
        "INTRINSIC.txt",
        "REACTION.txt",
        "TESTS.txt",
    ):
        if archive + name not in article:
            raise ValueError(f"{source} missing archived run record {name}")
    receiver = f"{root}{RECEIVER_REVISION}/symmetry-order/verification/"
    for name in ("Readout.lean", "readout.py", "READOUT.txt"):
        if article.count(receiver + name) != 1:
            raise ValueError(
                f"{source} missing or duplicated receiver reference {name}"
            )
    pair = f"{root}{PAIR_REVISION}/symmetry-order/verification/"
    for name in (
        "TwoSphere.lean",
        "two_sphere.py",
        "two-sphere.html",
        "TWO-SPHERE.txt",
    ):
        if article.count(pair + name) != 1:
            raise ValueError(
                f"{source} missing or duplicated two-sphere reference {name}"
            )
    guide = "TWO-SPHERE.md" if "两球补测" in article else "TWO-SPHERE.en.md"
    if article.count(pair + guide) != 1 or article.count(pair + "TWO-SPHERE.") != 2:
        raise ValueError(f"{source} missing or duplicated two-sphere guide")
    scale = f"{root}{SCALE_REVISION}/symmetry-order/verification/"
    guide = "SCALE.md" if "绝对尺度的作用" in article else "SCALE.en.md"
    for name in ("ScaleTest.lean", "SCALE.txt", guide):
        if article.count(scale + name) != 1:
            raise ValueError(f"{source} missing or duplicated scale supplement {name}")
    if article.count(scale + "SCALE.") != 2:
        raise ValueError(f"{source} unexpected scale guide")
    laboratory = f"{root}{LABORATORY_REVISION}/symmetry-order/verification/"
    guide = "LABORATORY.md" if "联合算例" in article else "LABORATORY.en.md"
    for name in ("Laboratory.lean", "LABORATORY.txt", guide):
        if article.count(laboratory + name) != 1:
            raise ValueError(
                f"{source} missing or duplicated laboratory supplement {name}"
            )
    if article.count(laboratory + "LABORATORY.") != 2:
        raise ValueError(f"{source} unexpected laboratory guide")
    channel = f"{root}{CHANNEL_REVISION}/symmetry-order/verification/"
    suffix = "" if "多分支推广" in article else ".en"
    for name in (
        "ClosedChannel.lean",
        "CHANNEL.txt",
        "channel.html",
        f"CHANNEL{suffix}.md",
        f"CHANNEL{suffix}.pdf",
    ):
        if article.count(channel + name) != 1:
            raise ValueError(
                f"{source} missing or duplicated channel supplement {name}"
            )
    if article.count(channel) != 5:
        raise ValueError(f"{source} unexpected channel link")
    control = f"{root}{CONTROL_REVISION}/symmetry-order/verification/"
    for name in (
        f"CONTROL{suffix}.md", f"CONTROL{suffix}.pdf", "CONTROL.proofs.md",
        "CONTROL.txt", "check_control.py", "control.html",
    ):
        if article.count(control + name) != 1:
            raise ValueError(f"{source} missing or duplicated controller reference {name}")
    if article.count(control) != 6:
        raise ValueError(f"{source} unexpected controller link")
    instruments = f"{root}{CIRCUIT_REVISION}/symmetry-order/verification/"
    for book in ("NETWORK", "CALIBRATION"):
        for name in (
            f"{book}{suffix}.md", f"{book}{suffix}.pdf", book + ".proofs.md",
            book + ".txt", "check_" + book.lower() + ".py", book.lower() + ".html",
        ):
            if article.count(instruments + name) != 1:
                raise ValueError(f"{source} missing or duplicated circuit reference {name}")
    if article.count(instruments) != 12:
        raise ValueError(f"{source} unexpected circuit link")
    if BLOB + "Applications.lean" not in article:
        raise ValueError(f"{source} missing archived external examples")


# One digest per reviewed display. This also catches a change made
# identically in both translations independently of the Markdown table.
TYPST_DIGESTS = """\
e786f3fdd6dd827d5e592871b29c17ddaee7822479470b9194a11720f24ff01d
5d96ced5fdfa599125b4ff9df2cdc5c9df55a10e0aa918dfd712d5b205ea3c88
3cfc369f626aa22ac8f80a3cc7cde230bf288fc1cf1c2382b7bf47138b1c07e4
984794d53995368df1477c32d9f6704c89747379f89af1640c4393c8931a8071
6ca0dc3f23001b66970d7138ef953e53d577028131489dd9335d2f43c3ad5581
31dfaecd981af80b506a23509f02f71ced625b4fe021cafb70790ca16d884367
ee104bf772ab72176cebe3db4734ec51bf5e9d0ca29fb74f9786fdfb5fe28ca2
72ca7baa1121fffb1168ba6d3ae232f957e876d78d59dbd6ec3be010160c9be4
ab1c1a2d9c5826a9b8ce1dbbe995e664f2daf87bcbdddfe6640b66a6920d0562
278d46ecb52b775fd1266448dce6b3eb080cb23201b58fd08b9bdc26d0acfb37
8f3f54cb5bc96839bf2743c25bc781ce773a483950da2bbfbeaec4dd10df87da
23b7393a687111673b3dde7a2eebc95331f17eb9a53335f970393c67761c964c
674caa47134e9d13f123b1ee214dc6d7f18df8346945f6276971f9c33747da40
d9f685258c9ccc252be9d1883d27aa7b7fcd74fbef2782d8ec75cc086a9fbeae
e5ca7ce5b7c599304de7935aa05c186f8fc4f5acfbb20cd8be220a4c40d54d4d
71e897550cef0c6dd4f372281eb7b1614c019c9133ea9adb0c9b475bab874801
6a1e25f310d4150f370808312423c22e902a3acf97ca069b64f91b167c7e9ff5
5210fe6707a3f162d5500cbf42611f94b07260c54776c82474a36fe657b88216
94f32dafad93ea14cbd4d43e43790444bdfc6d1a8de6a5fdb0c23330f1e18e1e
47aa0dc44b1dd277acf8b601fad5ffd0df5d64098749aa6ba94e091811038b76
26e9cb239e14af8447bf21d58c2227e703522a9eff43a834b3d7fec8c3ff4a65
08ed7b584245b28c083424f03eb907817220539f45ad9357b9b0adfd71179473
930f655e92b2869fc501713c95299724ebe54788c3f47c934bcf5a085d090364
fbda7352bfe4ccd9e89e1a002452a25c3d964189dcc040219a674ba932b58580
63d759403d8c366d65dc10db869edcf74408cdb1a61ac386b5a0dc3d4d24175a
f1d0b9224464dd10e7209112942a1768d58a6a0125cd316ce30dd73bcf52a0d6
00ae7ef6d177bc3be28d33341f50c752511d03768394b91410433d3df8728770
f2b7877c843844da5599f070309f2a71beeb929f9e71f6efed3b5f87789dbfcb
ee54879c4b70158a984e845d212506159c3e589a9e28da7ab74c107649cce874
33f86c48d5da349ffb61b0dda72727efef0679ef402cd774da16906f8807cacf
633e619826954f3461fce97beb87e990dcb855c03db041ccde18e06fe2417ce4
d1c40aea1f6b3e0587f74b4d99ced45179efe77e767b7625573aab02796ba6a5
5ffb21c422a3b94dee6eb3a443f44800c98e59eeb7e10f8abb0b14975bf139d9
0d3069bcd54a8919164322dc2873d9c658edb75101c99b331c1271faac1ebe38
f9645820f09589cf42f8394a16de0fc096240df875e735af9fc8a960d87969ba
4e523c9d9ad68ce811920650d04031e7065b7271c2666439643d0c22c51015b1
e0af6b291bfa36e6d8289da8f41b238fa623ad7aef9f789fd23f0e71ded2791b
860dbe491469505395c7a8276f06cc28e3180da1e04530edee6353adbfc5512a
ca923eb0bcbc0ed8471508bbc234242b478010f0486df8c23cb2ea1079f15bb3
f8c9de8b32f2024811feb6ae104d26f6d78d7c1d9fea999c93e326d1a3bb3f00
db9c1bd6ccfdd591b8780e61168b96f81ee5bc4ba3c94bdff49ad60b42411084
40a2404560f90de6920e7b00a449e96c7d32f9e1ce3ffda55609e24b48e35e7a
f34343c3053eaa1fe5b71114694d49ea0ddc2ce2ef5cd95c397a2ce195480789
0de0fce1178b435d5c3e9d03746398c803279d34d41003aa43ca749f151232aa
1a07b731af83ce1b45dbe9126fb1c45e4624e11f19f5fc2d8ab4fcb7cc93eb78
04a17c13e0a5d677ae5e085614f2548b30c6b465d907463696386345b1a2e18b
6e26510b82a92129b0391e3e75e7b4cd5b2d474e5c9b3fd5968301307e62725a
fdf0d8fb7e9be9c604dc143f9929207ee2c30c6cc836c8d49504f3340b6e7b40
64ad2147b58e6b8031d356c8843740e07e5a604947e47c07f09d06f11413eccd
a84f5988c636add45d2f6ea10aa62f137dc8ad1372dc12c4269431fbfedee84e
61c1045e367f83720d509ab001d4386a6efe3a7c9097d120775c62bb0590ef39
593ce298947aed6ed6d495c19c39f2fa280a91576a5aac4152de03f98ba4aca1
b34b9f20908e088f2edf04f888759ae1e3d5c053898ba7a5119b4e4f1b8be4a2
0515726e6a2d52811c71e9b7bea6f328831632113463a9331e30a752020757d6
8975f5062e7ccd946cca9662950f02be3e9bd4ea7ed1fc3be81e03a9c83eb337
82fa7f49b2b3aa0bc474a8348b34c8642bfd1a6adfeb2c4ff9dc16e0a87837d3
e8bec946983103c423dc861fb3c03030d908435649e720c2d89cbb542b4daa8c
325f37ccb25d0c4439a0a4faca339f0772e0865f62413c04467ecba7a6fdf946
f97a779426fa252710b1029f1e86b7e81929eed87c61ca363b954126927a5322
e169cc160cfb998163d200dd183514532b04e2bf7b87dd036c4ae0979a02b0e6
4ca65771c986d0636c849ae758925378a9371b13ca79caea4cf656be34870eb1
d61049a8891f413d04f938f9aec56f23fddc49e365750d3562cb9a31c262a409
2e20a9573a586cd286fe7512a219d7ebfe6b0f303f27840c02396347e450369f
54da604ccf400676081b1d297c0fcd994b4edec668d2e310a3cb70c5d4f3133d
8ddc6b3a3b9210aa0fbfe01c9ce841b42b613c6bc4f6b23338bb9bb75948da6d
8030e8dc22f724807ca034a02f7a369bc257bd9dd861f55e9148345aaf1723db
caf24c384e5f7ac6e9fb66ed7a3251061aaf38b2973d4594e0496f25cf8b6bdd
fddc6b5f141df45a9665573496f634e5d606ad88790cff37bba29e6134efee8c
655d804b84ad1a2456d2b4f86c79d6db94824bd224a40bcc8a29bd2f468afaf7
936ca84fe8fcb75044357f52dd10c6cd4bd281438e8299e1a440dbad93fe8b9f
246558bf3e86f0d45a29dba1c2fe527630b92e69c8e50edbc199ef4cbf215a62
523793ab4bec4b00b709dab8f691ba15fa94e294e57f21f20042c597363572c5
5178de136b1d690c3f063f6d86c6a03c76924f0aeb82034dbd2a8c79eedf42dc
7f3dc87e211a883bd6a6d48aa9755962703aad59c14cf242b638c8b4c132b47a
2d570cfff5811c91917ee7ba7a406beb60c456ddb0368a20199244d3014874e2
f9c0ea29181894d0f6df0f5c111edb4822026b1faa93e056e4c88f693e7bd7ec
4d7ad36caa280c504369b6055d9cbf48f25e10ef40e4f43a024398609ce44042
c86212b1ac3f16a921e885df2b58e053175d299320740823fe25e927eb44cf6b
dbac8fbc235ce9b6c5764a2c19a96ea4d6418d9837c83154f2b9b2dbb01a7fe9
0848ca7ae6f67be5df849ed8c654e62bf245da1293b5972ac6e25b39ebd848f0
4f45abccd3e3955a1517cfbb7c0cba42a8b969f0f847d88cf7065b175d84dac4
b50bec4818181f8e147b7134159fbe7d9f272c19356552d9682ce1b5062fc846
02af61f17d5ac9fe51ccf478e4139da2c27d4263a690446f3c9087f0bee079e6
1c6255e791ba063a0d9eec16969cd0b23459db2ac98d17ee6f44f597e8e0c34d
59de923cec563ade19b73d9beef1042edf0f0163076f29632c50bf08c58ee4eb
1abc6a723e3deed71873b5da585d2fce65105e56d03823deff6c0030c3aca877
fd20ba1e72bcf51829ee392ffd1babb79d87cfb64dd1d80728a2e2368be1bf2c
ec650ac99d083a0abe7976e8665b2206c3e657d6a236566703cf99ac3289db11
647de397f985a9c60492e95d2e022a9c69b474f0635a65427aee683e4426319c
97abab647f148899bfeefec50aa5ff39cf23a6dcd3f3f140052531e54b79b748
feebf9cdb44e0eb0e09d5055c4aff8f3635692052ebb8e08fa86c837695b0c3b
3efe6f308515bef02e28cd634c542d85d1bdce3f45928c0819256c7e7e54b297
f43ba6c04f1eca07c4b5248e039651b54b418f80f054966447dcbc9fd8f2a585
89b545ac4574a40458213f43156716b6379b3e83c9bf2624f0351d8ae4236ca3
e4a8740427281b13e48c7326916884ec247cfad6be5ee2671056af11479652a0
18c976161d5b45978c1da39f22d2eca2feec01d87a107654a783e9276273786a
a2d7625f0221273200f584c49417c528789dd2990e6d69bed3fa6c24638fb05d
9cb7ddebf4678f9bb16e9d85eda9fdcec7fcc101a886c4b00f1f2256e3c486d8
afdc14d8fa5d2635f73913dc0b58d0dd0790a8b9473692788c6c9a0485c03638
aa5384b88199513c0174cb1777592dc917a5292c3e3c6af15fee5d51edc4afbe
db6b513717cb85c825e57cc9e88811f639338a67092d2179861aaf2bf7449865
c8d272dd6f96e09a05648c358df0f8a5918b4621a0ab0bcc6b6ef8405960bc47
7cadce57390329ca6c12999ead8baa9b04ef7d1f52df5e58a6bf6dcf0a1ea8f1
c362a9d0897139f3540c35065fd0570efe5f08ae782f7f276d466f1c6ec14d33
0a26d2a9774a7add9a44f248cbffae1c69ca588e10abf84ce67eb397bed55e1c
86473b1bb2875bb69ae733ada7059c7e5dff007d607fcbb27c8a45d5470c2c26
e69bfe08276a9e262c6a1056ced5ed74af5a75424ae20d686df0a16ad698a3b6
dd41789243c0c6725157cc9709663213f874f22d3d7568ed60ade3971641f219
6591c47082fa02ce28a0a768c19e88acd05527365f348f2da9cba07caad5a6e0
343d75ac10e4d6cd1dd60863c5e42b0dc0df358f55295aaccc2bc37bf9535fda
57022354caa262b78defbca7cc86d3384f2eb4f788ae977989dc5e712b9f8a90
f1699d3d3e5db94896c861252c8e6b8bc791f965d2996eb655d91beb2f900168
cd204be08539aef4441dc0de67dc62cf470ea561f69e89a849a2f76caeaa51ab
276a977f92b773c3edc2400faa98f20dff3fceb75034d02c85036ac8425e7a94
928261cfe0265f08c31c3666730a928e5113e1aa3246e403b4b75aa214b82d80
ab76f4b04877a829ae5cd7f35244ea9601f63eab2131090099d531dcc96301dd
343b537da0978ccfac67d807ce1d101b142dc203074c19d7bc86496a349787f0
acdc0c175158eb7bb7c197b0de6003f1333c301a8990ad5a981d044a7e9e7a43
7e13fd2eb7d09f8aa6f29b3f129ae879b825785832e60e6ecdb04904b3bfe2a9
ef2011776682fe66c6318b0823a2bc15b1a6b7db286e6a778a7b73273309f552
aea5142708ffde139f403ed1a3c4574d3eabe9803bdc0aea30f7ed75356785eb
1043786075d7da6e382460f49738adf20e49c3c6e3745da633f9c560b277a8e3
9277208e103ed95499e910c0f357bcec9189c01fd05d2bccee8b87341a2444fb
2dfc036ade4bd17125a90c564b1e9ffdf78d83a2427bef85fd95dd1f2c8f330e
94745d272299e759ec776e8e4a7c1e6f0f31f6778ec59d5fb0502dec5761ab5d
f90f223ddb3c3ced7cde6b990232cd2af622e0abc6edd3cca284609645c24e50
cbafbfb3a7d2f257fe0cdb69c7fe06eb028473c3eca56663f356ec262e52aa94
efc130dbc961457f3d7a75e39e7ba4906c62287ec559f39fa82a504a467553a9
e5cddba27c31148068745708769084d32f4e53ebfea30f8db87a257cc3c7ab67
5c453b68b0f146c550a0ea70de250b17fa8cc800b7dc0f13c5fec19864e39e67
44ae26e70b63380c465fdd93040e9cb04b853b6a3d2f918e91a27a06b37ff80e
3c6bfcdf65261f83e92eb5ee19e641ea903883ee08d35a6fd85a52e7b06ac7ee
95d742436ce1a49b5f073bef4a696ab945bc191780fd3774eb22008b30fd0b24
0d2a9c18df0e4974940bb3b2e578d546b8e0863ab4e1cf7427fd92382179b629
3433de14914b1c09aa6f714bc33f7f34418a5bd12b8b0cce3ad26411b2c03ee1
7dcb4b3d9bf3149c7048a639dc5c61e654f08ca9ceceab86f4624514b52772dc
671078c0f324a9718d04cd8c63185b5b54dd8745c91a81ba10f47349cda2e8ff
815f4bc2cb86895914afacfad845841c7e72e3643788b6b65fbd1d07b388cf7d
410cb95e85fad819c7b450f5104042ac7e746d3f0ad94e5e4240ac7928ad4316
807c375fafee234e6c9ab9f0fffccc60671a670347c95bcbb93310070586b8f8
851662ded34aec5bbdf5871d7021337fd8f2ceba3b7c70285da6ce5844e6f2bf
41faf1d2808bc4bfe3b9b95974e741a869f4fe00dd905d5c49cc618ff7f1a614
873f7faeea9d8ea3a383c9f630d9b7326b1428f2d894249745448bfca5b6f8e4
efcde64aeda59e7e674884ccb645bbc846c8bebc74a46c90003b08fd59c3cc1b
dc80e4d7127a3ccb87979612eddf0bd08e9148a925f0f8cd6e778343979ca648
5ba34372ac5aa48f500c506584e7483c6066e1becbcffd9012b5f27b08e71fc6
aecfaf37b1add75f8d746d7fec4725c4b6ee21a5c523d6bacf87cf1abc4800c3
b0a770fb220a23cf02ab8f405ad1faa9d80abb640dcd3f08ba0392839ae40d88
66e28e198a69b7e4e5c1f524ca3d4ddd9c4a531b06a54a780e31f80b13682b9d
982bf461104248afbc379d3b963da203c3c4a88c4a233dac27cce0bdb126e848
f1e97c7fbed2d1cfb928d20147c49d54e384d738f13a8f1c2ae4181f4b4521a5
698d8e6533353c9d785ad6200b9033f0dcfc1f0229910208cd6d395076c0a0a6
9e705a4c285ee25d693ac8d55d13a6ef91b7b124749a92d159410df7acc2ee2b
cccd260551a99c944f76da786df5c1efefd2b2bd0247c9c8924dfb9fe6e538bf
2ba10bf8677048022e89467c3bc43bc0297302e0a890ed93ad85879afd8d5f92
19abba5c40b55860e416c08511cf9420dbffafbc6299d411eed03a1302d6b42e
e39ebadcbeb1eec717493bc1e20f8804415f2639745c23fb0ee4069cc3fb02c3
e645a2031a6316dfd00df82007534944d2eff879999f4b438d632c7174668912
dfa98c1c5eea63f5dd5c39bbd532f227f93993c42e69b96fb2a30dbdd2a87de5
1ad73bad5b54d3c0738b00afc6e6b5131d5ff9c91d8d8a8200e5bda2037be573
c67b0f9a3eabeac03514dedb36736d3d7c5aea3d24c9cb39704a47521bacdd5a
eb1119d97534a0a5418f1a8c291946f71220b501d3531bc02ea178668f630890
2f2b29a902c18432c22510fdde03ecafd378f1df23d94bdaf2b56396be15979e
e0dacaf17eb7b5275ac6e55974996fbdbc5cd7718cc193f6788ddf1f22411a6f
87cefc6c44d22de0fa78721bd1806172d0177a1a090c4e817528fd783b1c7074
08dbeef14afb3362f88bb39080e57846f744836d19fd4c029caa15b3c54c8346
1c0fd4734d9c3d8f839c4bf9732039e342e8fa2f5d7bd9af0ac8b1da08a0f29f
7704864749f2208696d04a25215dc5249d1873b418e1d041c663fa94491f4c9d
ce8d5146fbdd32ee1fce20fcc65c4bdaf023e7bdb829c1bd1a7e526b51c2fcda
2451b47cf1ba7a9e6e8fbcef9a62dd170149318f1ce9bc8840c11aa6c365a4ba
3e6e7cf47e32ca349dc5c36e5351f234bd9c0f2dc3328562393f8a1513e45790
b3272c4a8eaea3400d80e0e1c5c54e7e922d6fc66cc7bc63f97e2926a6f00d03
95007c68a860b2bbe5b669b0f4213efa3b70f4ac8a5c8e3b772be368ac013e0b
2dba655fe7d92d72af45cdff91c0326e226cec6c0365901d2f822d4aabb78e48
12b7a9fc6be06de563fabb07eb04dcc9baeb752f67820679d579c1aab21c5ac9
b64c1fdaf381314ccb073bf9ff0460da10fc498e14b51f9af1aa6a6aa6006804
31e9256ad8ae439aac8d86d585737c1d9edf1d97a63295b9a82bd56a257076f8
355929e0464fc8df11b5267a8f5bca25c09335ea0c295073c34724a7ff0d2cd7
b8a5c4a4ec469e3d6d8b1eba1ee26c51b3e613370c2d1c759bdad1d009dc70d0
9420e0aca5d85c40056ecb3dd079e1ba37f81c471bebc24bab65367322fdcd37
2525890385719727caa7ad5778e8c4d02ab4ce215bbb3f5d07fdbd9071213f69
e3d0de2e81424bcda329460e9f6690582c7569e9b26428d617038f12904d10c3
300f22be25a262d628950436036fd559a3316dfcacd6b2bec76ba741e8383ddc
a23657b0422467b31ed660eaed36550df086832e0b817e5d0c3f84797db923bc
970794522118b8d1f134b6c2e2b71775b918b8e57fdb28dd73570cbaa5ca9b85
5c3667fdd64cda886ea93a9eee21dcab0fc07fcb747a9b87eac1a07c06db7995
3d1de464d517bd6cbed4267b9978bd9b4c4a5eeee38123c9203973377b4b4389
6a4fcc7e2907a1a4f7829b47d3ee6ab05967b4f2adb7999f17dc01d35ecd747a
a3fc835e1cd0961e6e196c1245b285e91b8d8580d5f6a6df3c19df906aa96d6d
58fcb68105b89732f4844525e6c8fe702bb7ab6a923fd37a832989f51a1e5e07
c30ac8c499ccd057226c4743694c09588975593640857e3f8d3d06f1e719c254
aeb0f3fb5391887d45350912e4362da63ace7f2b92c22e676a9f1df21fa7603f
990e844af79ec5e351f67eecfcea68ef73a1fa2f5a6d686794157b1e035be63b
72039a4c04054e782840cc20b733d6aa5c507a75094dcd05828a3cd8f3a28e96
dbc20630fb763dcb2ee88a24cd3e9f7ab16c314819b1f66846c09784bf25cfde
48830519e5765959fc4377924fad054892cb51a1ea56e2511130c1ce4a78443f
865cd92c42a4fddde627af21a23be9607fd64d9d3fe64acfe24a349a6a073598
4924e7f98c4dc9ed485678ae904c3b63804aecf78c65277543c0cdd47a466ce1
94cc556d52eb0779e6b8dbd963561a8283c7f6ea7bad8e56e0f94b6beff2e395
e4fac88df944a9d5ccb30926a2ddf79dba417e3830efd90eb58a806bbc341fd0
dbc94d11df037eab4899551fe6590d9e9b3f53d01d2e2a00c58809ef658968f8
8417525e97f228dafc0d6a18711407cb8429b5588c87ecb4f1562602c22df830
553658b9da55a1b1e236396d4ab8a80d2ec4c6038b29b849c386117f1963450c
1fb48f7eb211557549322cbb2821cd8883fc023f06558c1a2eec42bf7fdae914
0192be711fcf713622f6a7d638b9c3b782994f7469549de6e1d92627c4211a94
ecb753913450f5c0e6e32a8b4599b03a5fb2bd81ed89fd20d365334634011f20
fef87fa71e2aa53167530b5949626389ce9db4fe05d9b71ec443d3f65e86a36d
4c495a434a476aa18d5fc69c6ba822e4a28bebd637ef6abce0c2d3cd3c8ea939
abf9e666f8a6a9d23fa3b6e62ab5ca3ba03c05ba43a0955412fb48e779de6652
c9bbe6c7dfb8fb5508a726a6474d1c34dd8dfedad523f66d89001d739bfab9aa
6a946fa95f0c6145a29a62718e82ca41b436cf0ac2af05a69fe262dc1242693e
265f1b004b99f68e21fee119be23a169e1f76be5cc443a0c07f6ecc0d0975f28
7f09b5e05404fdb6f228e89b26e018ac0a117a612a3ffa8685224e4f137abe76
252c38089b39e14c938fcd3335e0bda75bc63b25e853b4725b5e285b57398ab2
31a3784c9558a853b1e9671a4631f2f09498ff760c00de11bde8ab6077b36cc1
23469402641dc9706d7e6ae1fcdbd5c606e3fb69bce4c8d9c0add9a09c51b496
295cbb37803ad0b33da08e617de60919435a8362cf7d7dc2e8481482d3a2f311
97c33d84b4da848e8585c6454c7b10da98fad0158247842af0df63358228d29b
232d5645a762bfa29875980c37afb63ab95a6aeac2b85f5e9c6a9116fe8e16aa
427aadce0b948aac01705e678625a379ba203fec9a9c34118850cbf9e12b4001
74dd38632276578096a56976e5e848e9771893fee0738c57dcf5a08edc86ce35
8bdf98661c217b06e1e10b212dbf27da540836a409b0062e5aeeac56da52c5f9
f68058bc0f1177afcd5414d6a43c191b30091606369ae81f74e53d92ea42ffa1
982ef0bb9f324a7e5cb98f8e397b80cc8fb82d2bf7902767189e2a1d122b5dd8
e126a4523992ce810c70cc7b2a9ce1064ff3911e5220b1d425ca7db8c3ebfb83
1351bf092e9372c0931a30f0182380232d46747772b3d00aa460953b9916043b
103642a0da13271cc7c1f0973fd781e984f45140ae7af5f3290e4d07e1409e4d
3fbd2db026bf0fb270c6b3efde03b4fe3bb8613e508a35e9258a4f8588faaa5b
a79205bee5a7fbb214b8c001ad1214e8c369f0997d1e7b1a75bd0d1e85bec0a1
9035327cbfd644326def7d29a80612af00aba08b17df7a8fdaeba848f57efd67
3ba6073a48b6105d166fa29db7451e28b9c68ac2cbfb0118fb8a076e9654d52f
d1c2b78beec27fae21eabf376b67f578d8b20379adf9cae00b1c783170dedf7b
3c77a19a69d731da23466414113e3bd228fb9575b9540f2653af0f870baffcb4
1bde694ca4b8dd1456b4066002d67031e15d1b01d8a42367650a239ec248a2cb
bcdefa28d2183ceb1dede3573bb49dd411dd8e7c2c95ee278fe1854ec929e965
66f88f3f7b8960f2019e5bf0ec021c1b68d03681307b42d768c7656d7a90d106
0b4f9a98f409f0d3e67e49a77f4b27b482eb8b721a2524b49890abc6849075a4
604c88af510a7a3e9726c35c4d5bee64d4bb23a8ab9f4c39fe2a4c36de1dc9ec
f3e4dd77605c618aa695e11675cde591a9b898d9ab9b7009d37c134e2c0242e6
65d9c6ce9e317b76dd751c72d714c98d7c0f04b1bc26387b73be829f5600fa28
cb738c9103714ac8366e96143e75d2f92a119a2620195836e025c0c598f8c745
31f2be45de5da2a7e40862d944872ac8f7053a72e0b03cea829a023289253c3d
d83ac1a4e0afe1889dbfc6ef8b154f1e1a9cbe8e214f830af12949137b68e8e6
6e84f3573d6171bb4f7d0c4df229c401ebf97429d1467896c3a58350345a4243
adebfaf1c56be231a328da19955d38921f08c1a07371e6afd206fb8ce216aedf
d248a5c1850b66a4d82ac5a7b47cf7eac6352f9628269d1eb1e8c76f9a0acce3
6be13b73b9959843ffb4b56659c884b00688019484e7aaf5b07e097bbb21f1c7
777d1349fcaf0cb648ff06263b4c0e1cd58ab67e53b7516c71a383cbd5da53dc
be3f38f928e16716c08af48e1c2a626614ce23f3f516e61ca1598043ed58f70a
0463b36117aead9190bde5408ed9f5884dfc3667abadf10b824675962dcf9c28
a5f616bad40ad51a4f2d29fcfbd72aafce29694d133a2997ff53ea3e0bb61dd4
8a9ece83929862ac0bb3087b396225db75a243b630276a6d25fb471dfbadaa3d
450a6032388e3a99e86e56d22848fb8545e146b957dbcfb5d8de5860f6527139
92cde9911815302ce0d1c6fb4aaa29fa314ef8ebf81e355f30746ea3c3fa47b0
1a1a2e6f111f0a2a8f1fe0d8978d6bf9e4ff70cb328742e70d529dfd9cf35342
bba9ae0362c6169368b9aabbf2a544d1b98a3aa37c1026179dfe1393a6abf12a
cee30d93a8f10f44de5f57e05e6a412a44d55d24e2c08e693bfa6ae4e2218559
bc1600a55d88612af24d0fc415452aee00960357b2de62d7788c9f8ff708306e
740233cda2e2fcfd3ce73c5571d6bd89cba933118e84866e8827e91fa70e12af
6880ca69f02528793b419bbcc5247be670d4d95bd6338cdcee9c38ff51bd8e08
958a49d8d0df5eb670ee0c1a3feee1c2e83b4a688d17848677f6fe72481698cd
5b2c20c1ffe828d19e0ad413cedc18f011a0c0680fd31879064ab0601e4304d1
8e1c031f1a8be4e7bc1c0481f5349c754f6f6622864c50a3c1d95da533d62ee2
7e7330067953bd5860d3a917d05861f2c1855d72ad274ecab9d7bf95151c5ba1
362c171dd5a9b15c73a58130f737215d907bad1325a87db142d87162f6058e12
013d8cabe340caf7a3ec11e764b1eb20bd1c71f1b926c3593e913cc02fb5b62e
ca45aa5cde5c41bcf878d87dcd4e5800a231f532c4a98d5c156751ae9e3077b9
aba7ec32d85b2ba81f450aaa39fa34f4ac01bfd8adc81dac7c51a2ec71688554
07a853812e50ae10cd657313c21258e61f7b1d46df5b37aa0635da33444c506b
00198797938bf93b6d36fe5d371f3746d3ed596813eeeb2a091ec9cdd1da6502
431d637e6ad29f37a9cf3467c404bc32e53dc9f287793eef7d0f43d59656c7bc
d09a8f195e9ff5183015755d0f3385deaaac44d9f46b897093833ada6590eb77
ddaaafdbb96ec2f1182727c88a86a6e018375b9163a77726481ade6b7e315849
9e518ee7801af5d9041fd9f935c9ffc20bd4c00f02a11b0fc3e3cb404a9b49ff
7f848d45590201fac5bc27a65c078d000e9a3ced7a173e238022b92709a21aea
e885d9938cdcf8842e44517e25cb30b061cb503d19a9542039f1144c288dd73b
67f171b96925a783c155044679313427f21d964c4cd225744c1aea82f54a1885
abd3e38fcf80e7098d2ec8d34fb5bb288dae08a4077fb01fc30ede1ee1e7a9a1
bc733adafe770c6041681f737b0a1e0f8f7625cdf26026a3c459ecf90d925516
f7d90c95a2acfe0a80202dd26685cca26c2d1b121344b2a19be30e7d3796a1f1
e075ae78547fe1187a9b332a4478ebb79cc9175436438d6bc5cfcdad71a7b499
5fd92bb03ea61fe0512354964cf9a5ab8479b738bed4f3bf542a4b227335a448
e272c8470cb1f4b54c2d118591f34b30ac8860bc1587aeeb226bcabeb44e12f9
47d66aca94f1946cc2ff02be3432df9b69babc01dd980e63837bd309c07faee0
9e19464212a8b1cdb3445a4799d1218a77b6d63db18f553eb390f9439b69045c
d513e1a9ee7341f4f479ada5db35eebd55565db9bd0864b47c3d880cfeed400d
7436ad99063250d047e63ff545815531a577d1475e8fa5e1975d308e4060c700
734f1504af4f918fa05347479ee45e09e21330f47b25834893e01729860fe86b
f53697dc574b1656e2a4a4c3409aec10400bf3c3fa94b790246705608b990553
b558081ec14489510521b8f08fcf63983c4cc7a58da9fdf5a4079fd8fe033c19
c4089fba5548dd2bcd37351f7776c0354d6a3eb81ca27cc6624027e99b5651fc
6f2f389a1a50b0452394c4ec00cfaa63d1d1ae400cb89b184775cad34448ed78
6586a17810700b97b7e7060f6d2010f1b2aaf541aa091b4e058566d2a7946100
55f21ae1b2fcca2e103728aa4548dc6d2d80661653153b28da03511da0449566
5786c82c5c4769e6c1d9938f48c82836656c84c12522e40a9a75fd7b9c3578f7
891c568e7fad66a6efccee0fff5aca5a2f69009512b969553aa8ac587dcc403f
5583346409045c8faf0cab5a91f2a16a8a22783b23e8b8137717851b12a0c3b5
da4f8248cc4c227e876a4fd29ab7f70c823b900276f6bd53f212e7d5986e8399
bc02ff2352e38efdb30dd942525f924544da2c0682e8323d33883787ca02ced8
f628465680d979139a7f9d198e283030700768d3cab89b60192d88f55e79f3a8
ffece2403a4dec07979a9d42cfa155ebae073c5ca062c46d0e9be411b41582d8
17bcff2d06624c3a783443cbac86f42583bfaf37d2455602e768186158b8905d
d98c0c60bcb64191c7cc806849890af685ddbd1426e6d3d2e67f1eafbb79a1d5
3e131a22680f10a6c7716783297473e67ae7e0509db6236a96e1c2ef97a06bb2
f53f7add9b56c30dc7109d54fc066f52987fa2965a19479a8cde553e516704b7
87d82c48f9f93ce58d277b2d6c711175d97eac873e541b3c5c01b130b75e0045
e70cf9b326696ee42f58f1292cf91ac660afa2aecc9256e908cca2447c623a62
359c41710113fe9b2e8624f46ec62ddffdc15ae12a42c408ed417a3bd643c993
8870e129cb330b8f2fce6cdd6cfb305616241f5a4c29e9d5df64f705e6b9c885
7a5209dd9c8649b53e457194856ee0ef5c4b0cd525319b70ca25bad62d17782a
bfcad393669c40cc1f9975791409ce92a79884d4f1e33ecde7e67bfc5ad22daa
5eb62b25f5ab7c92ae06ed425797c33982dd4a65e737e42e453051120e0e4e55
d9fcb60e164528d528e688343df4e669b784988c0fb9b1006851ace09d2d1cdc
96f93911e2d2b0b6439edb8f810a7a8497d177e1db04d39ac9e2437063c3ffcc
d28f1beeffaaa90d81745f7bbddd979f62530cedc9854a835a9495dd3aff6f0f
0c2ab5b2f7ab0f53c30284a40c3a74bab210b5513016b2258728197eaffbba10
f8a3d535a33f8f598989a098bd5de256a193f9310763370dadb2a02ab6a20c87
67e5c1dcaec7a4cb47cbb7a5b4a80da22ca959ac5acd1bc70b55b58136c415ec
be59495a4d4b96a935cf4432b24ccbb8a765461fa8250bca2d94ba0b962d7477
f642a7e2b95c7010d978a3836a6e780efe8b65a89f2de3fcf98aa36f53cd8162
1e95ce93db74e9e804728197a277bbaa2e679fe106d0b824092e35f0b04e50ef
262ad656a9bd97218334066b06e0dcbee967745ddcf1dd3230acb0d295490192
c22abd6a54121af0650f59ffeebe1605356e8840d2f323d64cbfee8aaff51742
e9386a32a208c4ee5bd6f93593a5b7596d9aa992759f1074d99995d3a9943459
2be2b57420b5aff23b29320e1c1921be22737b04e237afd8b3ec112ec938ca9b
5ba41884c6a5fbc8958b1852a27d7fbe957530fa474ab4082fffbe435a18472f
5c826c9f03524a7293d1f3c45e0df778b2d0d81dddd2f587fc85c8061e8e2b15
e7417b04031f4123423670a8340b61a0f780e23af86521409872dfe56332fa49
eb16eaab94d41101a0a68cdc6e10739e1a8a56fdefdf74ee6930eb9affde8a99
7eb9624f8a55deecc814a17536e5153f2231edd4c03599dfef13ae0092a29a03
cc8037beebdf7ae247559d6b76e602f2bd41c8228b1ed34b33b975dd600e79ce
2f5562c44f1a427fd7c78ffd2f128789bd0009ca3c2573c6480b63280c114938
b46218ef63e5a91a388ebcbacbebea2741e395260ef2f53bf0506faf3d586cfb
53c5d5e19ee358786499db754e8202f0dfc5ffadc9d360911c7e9d11985636a8
d0e0af3c0aef51da4d47000f57e495986f8b258bf814617bf74d63c97db39606
ede96d9b863693f4ad7b9d30b0365e5702d9ba18e841a6bb8389d14f64d11239
08fc20064e311219301d21564dd0bc34a07ba61c6f003a0b6470e51a9babad69
8e517ba1efe09859d45213e7b969d0c4fb2fdcf69e0002d7144eb514dfb342e7
34f50d1eadabc490a2cd1e354ca955d2113b86ec28722467334505547c3df7c9
4322730c0c2bbf7f6f8c33bd67c4a5daafa073938d8144f9518aacec19d8821a
08c7b542c02d6ff602a66fa54581aa71a947f54214063d482c37b3ab9f86d927
4b1e16aa9026fb028fa9b8292c85f0f35bf1b531b7e9e54bf2430f602a573c92
c3eb1d1a863d30fddd60d12cc8cf9539c5a4e86d502a67cf8067503cbb2b0b8f
ef13de06f597decf0a7f2310120f2b7c7209117471eaa4ebbd577610b4c8c05c
31abdcee95881ad15401fc6aad59b1ff52ed1565d3be463a67189653b81ca643
ca842e6161a6306119ac7895c75b946422714ed066d338ba0e4725e348beafa1
ad960c8fed95e28f559a16806df28c11e777b554d309b5ce2c5cf214a91e71f1
7f160ee6ca30fae2b876d2b382c269e4db79a1083ed06a0f89ae7230e9415d00
db4dd2566651027a0fea1666367f59742ab223c864516c3507c7c25d8fd1f5c9
edc1a3dda03c06aec55b49ea15b0e91777655e0d05ccdfa65de78d4c8239d552
5fbef01556f353a78a6a55ce82cf836f9aeb50b89bf5a98496a22b1ed853842a
4e271fd32b4634a58634171aa104382fa4d197725284f55b6f5e855258709d2c
122890a306008b96a446046fff9ab6ca71945e2ac5ac11965b24100e38751549
7ddafbb729b63275eefc41a8290d4104af32d7041dc058e1f26d7a2d74d4dbe3
57c99c1646ac5b2c4fae4127f00a0729fea146844d4200daf5ea511f3f050771
47e8fea2ef3046f09451b5ce2f9dace06266dd6ce9791643baa02fc337d6a8de
0750ff553cb1155ddea0e1f005f1d18b421035d7748597bc1864babc0ba5cb30
b989c901de662ebf16808caaa0d6f5a5cd62c93b38965e4a7c4c22fd0dcade9c
e954007727cf776c849db0416a9152841029f9c514bdfc5b1d9b5a5d75eee5c8
5811d02c0fff432d1659ef8d848a0977f26a61a4d8ef3fc0136aab66081f1be9
0e1b46cb65eea6a84ac550a6cc413b2031c91185ec220be53712a4b9145ce529
1d4a3ce0bd037d6f60d76422f6eee659c175cb3e52b24f6794ee4f0c265dbd4c
cd7f68bdce8a8ef5c4bbfcf20b77d24b6ea8ed221a337a95023e1d6c572524b1
54be1fd94c7d35e86717c3098dd20105399fcd78230f7e8136695ddb9372ce89
790caad8628d76454f7bea25ce54b5bf86312db4649484933fc1b459aef3fb1d
7fbe34055052fd4289bb67f35d2a3cd3767a9879348cbbe2ca891cc2af22b082
0ecf776f95a51afb3759c3c86bdadc0791f581d81952df1bff3c9ec4bc66d5de
3ee1b76360d2d6dc9847b1e442e6e2a6981a89fc1ef7cdfd3ec86093331e9097
ca9c3925a1a7c5e9e595dc42dcd0cc550a8de05e02a68255420690726202b073
986186b54547adc078065e25faff9ec41dd779b7831ff309dea4ebd779c8a0ae
bba25e70860d9cbb62b4986d4d3c91b1214780e175ffe63f77622563ca786b65
9ce0e4cda870d9bb1cf865c388903cc949942207afe7cdadc667bdc76b0074b7
1c2360fc1a7facc1fcd8a39ddb1409d3aefb7560db828693be646d6ee3d8d25d
85eb5f848b351fb666f3e7f10e55cad60f373344727202cfc6f1f6aadf457700
628bf81d85d86e9e221d3fd0e9ef1b55723a7a060e7356d81df81a6d3ccfa816
c5ff8dd5c468d7d0aeb724c36cb2354ed48fd57a8903164cb8b833565ae415af
cfb28a9ceaf2bca7a90541e29e2a5b61b6d3c87dd0e49aab37346bad8014d917
bd503948e6abaca64aceab8599203fb7135de3c6c50907857b1109c186323cda
0d25eafce3d76c6ca59b63b62017ed4de75cd24f0b16b69700f37dda1d696407
1d6cb8e9ca180a029b3fa6cbcf59153d348b8e86f075cab127fc99ff9e693de0
e5e22665dad9288deeee8eeb22e1ae75504d9ed8b0933fe1a835aa7a481d24e3
840edf5b8ffdb5677f8286320bcbdfe07d8b5b495c84dd34854113b6fba0ec6f
f1addcd1c3d19eb0819a7f48089a9b9832198d9cac9ff9b34d2ba3eaff30f21e
ef4d2d838541fefe7a96af940e02a711f1c62065f90d6f7fa1266dfa6c40f135
941d76d5aa6707666b3ba03d88679e4678ec0f5fbe44107e61d367cc21c60385
56fdd10ebc9d3d72596739c35186fc7e5d65d2514a8c4810aef7f60ad24cbffd
ad6da5a4682feff5a7e6eb6e837b3a5c148f000d3d369123070a2c71b70a6248
674189c48793bb012bec9bd240838df03571de272822692f6ad617f79a0fd142
6bdad4b6557f2a124151ba7d0dae4b9ece861c25cc05e9b893ce1c529fc1bfac
ab3616ef5b56236cb56e6ff7c6d6f9c9274e2da324565fc9c1aaa66b7fafc636
2977af9f6c6ddb4ae73a5eb40d7f4be50d09433425f72f7eaed86f5ef1cc884e
f59a06569cc4ce3d31a7078751a45dbccecad540db5caa6f26e2f2717d31c334
bcf88477133bd968638fbac29e0c31e47d14f1b0a4da8a2343c8be58695a28e4
f397378be7f67a91164ed507b16998abad94c676a627ab66d95cc9196e381bab
688686dea13a4059c9ed78c8cc9ca1fa62dbcd5fbd00433e2920a431c81742b5
151cb10d4d705353fd2b3284cc61e1e3fed7f61924b5ae45307617becf2fcb22
30a462725e51a3a09a5385d00de4e4b2a88b9b04c5cd2b95f3b3802e2e4ca91a
dcad29ab89d6e8868359d03d0a7b1c6d50870f5370c21eefd3047a064dae17ec
c6d892a10490f58c8bf117797d4c2f8482de1d5c045251a088520d6ef8833684
36c2bf6f1ca6a21c355dfec4faecaa0d1eea81b4f879a4b5d6d09b2df10da552
6d245f2f7f33a04ed7f9ed8af0ec4987d6962af1d8518e5e6ae7dcefc33055e5
d1db37e1852a8341953805cefb329fb339a64a3b85203d86fc9244992edf7663
957c635ccdac5b38606c55f611876691eae942dee474bd2d2be8b232954ebcd2
e7044e196d1cd22f64a7aaba9664a874e29bcfe6d33ea20250e59142960e4602
47272f9dd3f0cd0e7d8923a81c15e7b5bdf5fe8778ad46544cec818ca9c78960
ad77dac58f4ddc61a15e1823a9877db030e3e1dbe96e2bc532ffac5e1910590e
04ec474ba31a2bdb81cdb2ac7f4013b1ba8d531ee28825e71a23207f6ff73475
9f654611720d8c3c4e45f7b6026afaeefdceb1f40ec52dad45e8f82a2870337b
b7b47bf35976a12e05f4a5a3fe76dfb50493e94140dad2f982683f381223a450
f6e710cc9ea184b317792e2ea72211c89ff1310bc8404e9477ba92a97fa18f1f
4d420af97568d2f81a23e5781f314f940e4c59f13e3d10cb7df0568476715cd6
aafc66900e515d0613c86d0e976d0a30b2cd854fa78dd53add1b619632be38ab
bed9b92d33b349187ca50014f3d10d880b6f0facf322c22db71a22b58ba9b2fe
2e470828462f027ae84c8a0e2d8908b5c46d8601f12aed3b5aa8db5b5f23f7db
dbefd8985b8c85cb438fcd7ec992fc730d103aee9f6bb94189108e79e78ab844
9b1968a7bc00d583cbf6f4b4da781e5c17e2ebf3775d1fd853e302cc7c58477c
5be374d17c48bc2e0ffe8ea5cb8789669068a0f54584264f0a0931a6f76fb10d
08e77b026a553e8ec81205a8f5ba7c0408b82214d86dd35fb6220b72fbc3f616
bcd42a7fad79e22044c2b15d7258bb447f98e910b86c69d9572ed9bbca6e7e74
60187c0da337f623ab33f95a9adefff503b28cd09c4741dafe169a8acf9b39c9
4442c644724cebabcac43f3f47af33b0574170708b211638f8b39cd3b59a0012
5f59249cd7f309ccbebd3ece8c4270f75dcd546f64bb782359ed097d949fe362
751cf6e9f75bcb1809790a3e1c43d53aac46dfaaaf76dc858b118bfc7c9f1168
5249cdc162e3b34b20ba32df9fab80929694edf95afd8f47c1d76cc40544d64b
4dfa457e9b88329d81dacb4190d14c8b602122b8ccf9d4ea998d6803c5356365
7f2bd4ab3a5c36256689668232bf67c459afc1d771a366edfe9c6ce2ad02eb7b
bc210cf8c18add1fcd21ed6778aba572cdb14192ba351cca2a848fe596b399e8
f553b590e61414306184ecdce49d363af2b39cef53be93a0366c3e77b14f72f9
74d643f9645aa02aac4b03748f986e33f78048461ccc0e6f30e66613c038aeb0
cb568a6537bea88bad173c31ebfc963e429b8c00c3b0f7745b74478097de9bc0
188a6f4dd058b1dd587b89af9dbc8e504de514d5ae88c3dd28c307dff050e85d
3a805acdc6f56f087fc35fcb3bef2182e0337a47a4975a29e1d8e0a6e5c91862
9feb715ff77cd615af2d22646c8f632cbfb03cb7e75dc13eeb8fb176fba31c4f
f34201a598a20db20b89d6acb9215c031aacbb320363d31b544fa0edbb073149
cb3845737674be37a412a18eaece37f94e730a2da0b753f485168a0cf0c86ea1
74b51ca4edad6c42f23d575323e0def8f9f25ba4b7075b4f287bd848b498028b
5775065b453565a12d5cba490ef6a7b84adf03ab02e5186ad9c38f28d7046657
177c1fd11ea776fda68479f15dec1e5b2491573071b8bc21d04f6f9aadc3923e
9ee5407ceea2213fe02063c7b9e197a72531abb06e1610365ff07badbf9eb9ae
b07fa51f4d9b4fd9ef9f32a2922a687fa770cc7ff76ebda055cda5763faaccce
d48a850a0017bc31d7573a7b42a4301a16ce95980a32b8ab6d396464004abc8c
21a215ac9b15104ba00d579ca3e70615ef7005e8096ea1e35f99dd708c038e66
6cc9f9acca57e452ad51b94cd40b8cc579c2e5363e2263b0657a120a08decf31
4a9048852440b60ac7ae905c8137f6b3795c7d62b7ca9429844bff4c25b2f6fd
869e57736ff98b06d00eb58c17398b01dcbb6a11927c140c3dcef50c4e100bfa
165e2c6f637cef43ead1b53b571d8f0769d144e5763f5d835ad9147a2b587207
d3662127663f8944b9c3a4fd713ce7e46d6dda6f79d37522aac613657c44394b
1f5b0cf9738ab90a35416ed513f990087cc12211cdfa682ee9f8846a52127ede
7e2c83bb6d155015a7992fbd18d3c3d6d0219a003cc138f962d0b270871045ee
40871e840cf48e9174c682f9e5fff4beabae979aa0ac3dc2547cb47bbd29e706
b026c93422b3c39718f76be91cf130c131adf539ccc4fb137f3254a2ace3c615
40c554d987e1f02acacd18d5b6f5a1c6de41d756c5ed21816bd61d7a7b08bb67
f80d5ceb1f29ede8eb5bda9182e13204ff63976ab0600c96d453ca470b22bac2
fc40afd9d600b9f970a4e48e6429e0ace1c3547a9fadaafdaf12fb91866d32af
6e9a218666cecaa659e5db08aabee016e44b358a8ad3f23fb6912fb57a369b88
56ac89eb5807c4b04f5948a692727aa8ad19ae079af4a27bf169c99647d9f0e0
434d732ec7eb38fc3e4f139d5a6d14261eed939f79aadcdacf6d9a4b82f79a30
3214572808fb5f41e00c14158f65610b139ee6bb9a9adba9c2c747958f7631f3
4bc39b58e7c4fb02e39cee875dbfa30f7438fb81c623e5495f5519cae140e166
cd09c5a4c7464138926bae775958cd0b317cb7d684a36904dda49a293cda9bfc
3fcebd7e87aecf5227ba29c77c5b5f885f3302b884545a50f5d33df82b96c640
05cbbf2c528066622f05dfd872721622717cbc2aed735bd37deca0854f3348cd
a426b4f61c86407cc950d8e95c5997c8b56d49b09f8f6f65eea48238c957e1a4
7fec495422b0aa1f5c3920f1a4b5c9f5ee35064b930689b695a65320f302d6fc
63d844cf855cb76882a2a351fc0c90d578ec315b024e9ee50d73072fd930e321
e997c7ef6f936085bc18646e3d0761f557c9b3a50a38f66171423fb604ee1a65
40d2d11f7ae82e2fe942827bb80bed94d0ec5f016c87e238364b6937384e182a
a8d9d664ee98de6a35b1c9fcc55a6bec124a4b73039b2c0aab1ea6768aafc453
a1ca21cfaab38008fd4bf56651b8b37a214e58a3c6580d22dc1486e0cbca6b7a
362f80d596f4a87b9178320669e539dd7107900bd3282a9c6be32b601d500c79
175aa7f6bd37feac2d219b31f941e45e32cfd057b06d17213f4b56527e3706f7
74b538913bb717c75364729c83b13d54566f6255ffdac51ca41ae779a864fd86
a0a7616f48246758143f1e2a3fb0b9aa580079f15b536f9a482567fa9661fa48
99bd95990fc9535c4cecb5f33a8025df94eb47e4f864ade2a3f2e2f5f407746d
406f645925dfc48a81976b14ad5792c843bfc0555a2010c7b892914420771897
388e1d93aaa45a18fdf02166a32ecd2808ad7ba8b2e10f9e3fef013674c36f78
b2a29c6b31dea2f979ce7cc2f6c615d283c2ac86c74a497fcb43f9f860780585
404d047daf6feef0c91b1dac2fa4d3213db375caa671ea8cf2770be33060369b
97138706d77f494f6610ad230ce4ddfc215ab850406d66f7aac189e408699ba4
b08656f6b6cc5c8d807febce35049e7ef350350a22e966a2f7f84b6b56005345
5a1f25ef14ea4f6447b91c941a3d65289736fb12dfe86b9e91fc7f4d6907fabc
813789c68703dd1c9cead28b8a3979db5f41f4f461d774d673806d16fced5968
04ea682bad9fde042d0474e6c1e302af9bfca55c3e941b6b85867bfa722ab4dc
929b97090fb9cc926f6b6fcc01fa2948c205608d166929b455c292d334201fec
06f552cbced03ffef4fc67c1e09bd873faa93739f80d219b728ebda43ef02630
5b546170cadc4220e8795845dd69e16286e15685a451735c4104dac6a5a40df8
4003fdd017a4e1f19b063a4bacea1ac8ed3f8e7f966659762695b90a3cec6238
e9207ce68e09b3f8dcec326bcace36a5dfb905181a5370fbf6fc3259d75359dd
898253d8d59af564167f8e263c1599d2886288889517e94514bb4885a43b5d2a
19a7d7d3f0baccb40e425cef8fee39e3bed975c64c86d2642568cd33cfc6a69e
e51fc578e032e4a7610cda081aa4dad01b360952277287b6d3c5427e4a1cbe1f
da34d5b237335a8acf2ed526773f7bff239294f34c9f319c4863c49516cf0cad
2c299ca0680b22a89c93632e4641b0c6a2252cfb048a2a5816883bf1cf0c83c9
0ec836c6ddda8fe3ccba4303b03eb7f3b71958ef8c8346b2740a1812881b14e9
d3919b9a59156566bb737bdcf29a3cef5ae9a19a3455af49f901c6e36e7cb5a1
ad5fec1f30f2075f94ce71465d516f2114a7577fa91e514623217f4c516c5b35
f8cfaf05cc2519b54be459a71b988a39b62281718eacfa6f2745d9cce56cd141
bc7f6365b6bd1b825faeff6b4739de37440201517e2032adf5a2206e46e58fcc
78c40f7e1f849de517e01146df39416553712cf63d13c8a4e3ea31b65539cb5d
c38261d564f5e2c356f01d28c02bf7a9c6bd6fc019f6bd721576edb289d1a25e
44c33a82f6e2f6303c9781cd8f3a7377a9cf5a8bcdf2aa55c0f3a8a0efd73c66
594e9fe9e78212395d61fdfdd03a19c8f3eeb66b0df5b81c903d7176d107cf65
2322e33b5cd5dc8bbf867a54d2549dd3702365246cd77e303d147b10f60921fd
c348ed2688d48b27cb26817f4e98f86189a9a52a71985fed7d637840ae4477da
d54674ccabd40fee436577e049e1af45f94779b47ead4918431e67a4b4403822
0d89c606f13375a24983dd909d25bdb080d588f136cb45315b99fca6351b766f
b3cfe9d4622e52389b6ba0b5761c19fe47013638bf65d10f9f98037f10c4ee7d
e1235644be66cc9b6456f8b235ee524a6cf8d85e122a2b9e5ffea81780b47fec
694d3fd918fd264bfe4228a9ef72b8fac8ba95d46b67de9ea8773677c9e25cdb
f74d5256ac25e4bf642c7fc50ffe5705c67f418da71ef14392f85fc69ba1dc6b
22a539519fa6e14c24851ec460df158249d24e7daf5ed44f139b32dc1a5e7896
829eb4ea7a995619ce6d73c93201f46c9704f4b89f514504d2f3086074845bb6
d5d1223a89875aaaba2259177cc34b744ffeaf3b51b2a1e879d409b2beca6940
d92f31aa4fce7d4d0f989f195516e51629e71961b5a2e49af2c39dc3e16a9363
559e170bbf363ececd9a8ffacc4f53717e13ea68ae2c394cf479e2f0b362a78a
bea88335b9355505eabd845efa22cc78a3fcd6e323888ac6e296ee5ca78ed878
8ac5ab4d08279d4fe3d2d8220db04b59819ab137a096ab1f04648c9b4b14dc66
efdf251332fbda5d405b0e545cb86f0bc000304724372b6987329678a195b356
94d233e611639a838c539f9d955babb9f55e0ecf861061c1be91b09c8e36d8b8
49b170e07ba854fbcadef95bedca3047b1165b17e7161d279c8c8686066c8752
aa506f4c1829be5c58adc972d4841ae4de7cef955617c855225b7a2203dadc0d
325f899b6d2d58eb217f7bb5e282b4b9fa9d5bb54da0966bc45a9621d59b6cb7
1f28c411482cb62b4396df099d13353dfcce9168a271455a7557c30c7b743b82
2e032c023d23edb506b46b9aa231dd98a67e7d80a79a7894b3bd86daf3c79f83
52b576a11527e3c1d37af68a2f9440e5294a734c4d024cc2b9fcdf521c4c7da9
345eba5a1df04ad67681d48d8c73627e64e913045d731389054a3f2c491b8b50
7c6f5d4383e6445a9896581aea778351f0d78021cbb17ad0ff0da8a3a030e117
1f1fa08a92eb7ee2b7976486c7ec93b711a0bc62376becfec506a79336c82c74
d7199a662736f6d3f3a1b2a93ea7777957605c975004eeb0bac0402f87bef3c5
422d799f5c517c5df69c3824add69221ce00c6991c0a95693da62970cb17c7b2
e8cb82ef624812715d679d271ae23a85f6514851ea82bd441a65e2263fac39ce
3eddd5daf4637c09af02ebe506b8f4fb4185e931bd0c416e361b939be7300146
73fbd0ba48c80e36193b2f2822f6f28de5a9e1ad835ac1f9e44700018c9f64a2
553d8af497a06160a21d537c161229632ca450f38b008f5193b8d72e9dcf2553
d370f0afd6ef7b48600ceb1d2ef8b85a80829f8f026d3e61f546f101d45415a8
24d9a43b7d7172cf6b8152905246c06091a30ca2bd449dd3692d3838a136b47d
c4e42b9972326ed8b3ed0ee639f7029bb317ed279a69286da64e2b8365328cb6
6608cb0b3b167b9e9a51b18430d608130000437997e9da438064fd8eb51b7dff
fafd35c80411d0cb556b765a618aeb21fad63ebd8bf0d741c410cd0851d24846
b137636f820b07a6a9f4bb115506c0170712696df65d81d59932edbf32c549d1
d6afbed467237d752e374212755f66f5fe19abade17942516f9f4c572a1c4187
7a8204b6de66b0ba0ee15b47b87de23e7ab723ed3407a3795b29880deb911437
14ebbdc325a08c5bbf0764a4d024b18a1129c0fd501b3ebfafa4b15fbcdf24de
e4a383209cd109381e84fe9d4aaae7904ef484eb409ce9f35af2bb4058268e5d
b5553890cea5e53080500197a0e693b063dee4e56faaa9267a54ac42ecf39b21
3c919148be12ca6e42e1a14e2bf6655590ae5e3cb9777e17ff0b9cef7509a0ce
36374b4f3f7d9c7d56a1b74ac976dca6ec1c243df202ff5a47be13ebbda0ed83
782db21f571bc3cb25f65dc8ab53b9301e66545ccd6a1e07bf615046031258f3
859f295558237f1da48a5b85cb58f065b1c17e76369ddece6b788386faac1679
9a1a8fbc78f5b0dc155561a7adc62346a8081d83c896bfba9600938093200c5b
22641c40c57518c876c2e5b2fcb059cd1aff92511012af20ab8f390b875b8181
7ccd7610c016c8dee33eedebc1c69fdea69ad68e7e4b9a3538f7e64753c50439
faafb31b17ea07d403f572ea48eb7461ece24e632074d50708d846acd57bbd54
499422f6c6cbcf9fa8ed8b7bc9c658ccd11550cbd1c4d08e36b003b216520f95
7d76178378a6912e137a1d8d333d79a51956bd912b3c0089f6345ac49322047e
2cf18a04c03df7a086c4deba2a3d9e31185a0597e0c74f382286749b64efa799
be756580cd046e0bba519b862cc6344ef560fd7d671113d63fe3f82d9b0c7605
5f6e720a8dde2062f021a9a02da2a062a026a3a7ae686e730764a75976c6e577
c1ed5da3eeaf5cb78ca8bb68a318f3daef8400212fea0f3f5d5b3be925410b53
c5ad6524353547fd05a4da4c4bb66e8f0438696b2fcf00786e2e7aaaadf21c35
6d7b723f81b488a5d29502f611a70c209a0c93c2b8eed086749e271f51116a53
a4437e5879020c16d8c1ef4dcb938401f28330c2f592038fc80c8a51cdb950d7
7ceb1b5412aa8c0c8c4cc7b687fda3df2dd74b2995d62fd99340a40b4b3b3763
71d00b035c80faa7d94faac0d521fc6d5733ba9cf146c287c70cfedc5370784a
b6efe3a15d36255351b6178ce3d8307478a6018b079dde981e2e905b39a9bcff
2ed07cd999308f71542db351d101b874327379defc190fdd80553e30717b0778
2eabc7ebd656458c8ad73408d1b654c2998dfce1e2047902c0fe497597f9a53d
d4243a1635d1c1fa83c9aeebe85238594718b810b1e360a5a466a1ced9cdb582
01388d6d8fc1840f6583d8960bdfe9b772b0373118b07f27760922191e431340
d93c967a2eea4ae15324dff17b2d87ccb56c4ac476a2e5e3cc84012cf10c419a
77b69fe101832d3004018032c51f192edc23d8876254031c4a52d5adf94afad4
7bb2a736e7d0a0371acad18fc9f10751fd786ba3622e20346c8746110f131074
69772f52690738bf00e865a4390a8db38f754c7f26ba2397dc25483184e0e1c7
6568451081fd24c97f12afdd648c545a503ee4316808ad237b4a80271cf4741d
eef9c86e41cb8dfa55484453098ca396a469f66e1edc60dac9d9a596402e2c64
39baa2dd3aa8d725474aee5a1fa66ee93a8f7e2277ef9c676154df739f463fc5
328d8a6a1db25199471c5dfbefd7724935747fcf10a5a95fd99948523fa7d479
b0bff8508bcbc3e5f8c63da93fbed90de22bd9bbf886cd1e9784cd9d9c39c500
fb08facf84f73432c8efdbe2b4befaec67ffde8bb8928ee3a01288fe48493f32
9aff89be0e547e15d57cf8ee7935d9d1fa029182d87ff3bfec27db098339f10f
a42926163e5f67deadbd15c0cd938bdf3ea1ec183e845763fc8c6dadb9165c0a
fc6a3daec447dc34414425a463e36f4cfa2bbe78ebf003ef6be0d2cdc33ff1d7
64195a45fae40e6748aca2a6ce00306f23949daf41ccbd32337f10c80806afcd
3c45cc747bdd604a0c495ffd7fadbe18ea22ad1410159a0b119747654d34662b
b32a2599a472384e7bf610fd4500432e3206eb697f39125db84a80196cc1a663
8fcfde6d12556bff499fa86d0dcb08259223dc1ae370548148676a76b7509d73
b63aadb0cee7cf55b6f48a17751daa470cbbf277c4d46361f7627feb16962b8a
a49cada4c431da91a988ee576f5f561af6af265904add5f550038510e6fe72dc
6ca0305e28268c0cbc8322e38518d4dfea581b38e62aa44ca01c3a588d5e8a76
ed07f86d5d7781fdf60b9dec7153f66bbde1ab8850207b6d2d0d688a08ba979a
844f21c5dd339c6675dab5eb500bc3718f38495ff82626d2eefc2a4d1c77ebe8
1e5898041f71212990d18e65f2f98d3c61404c2ad3308ae21f6fe3f06f09e005
0af6dad9a232b016ed860a062ce479eab217170a5e79ff5b6aae70d32687f5d9
f53764fee957ee54a221ded8a5f07bc74600ab07a21fa06ddb292646af217b62
f382297e0bce4a56ccd6590ec8793bbb3ef4bc642bf5c3e2b88681994429eb4a
49c66cfabf840d34ec8f3572195b1d0f097efc03f34da0c4e624676a161ce8e9
76a03a35d9dea2ed00361bc2c3fa5dd3c5b226dfab817c7f1e162cd6a3796246
e44e4126f157b4098a898fefb75af534f9ab5e61ec25ef64fda077605bd02510
89d34f25f4dfffce4aa45e6dc6327b464da0c609982a5d0b0008df0443e7ece8
734c9bb9205490d529af8a358210a63ed781b06a2108866674f67002832af03a
9715f6ef4aae78aa6a98bc34240652e41336081760de787631e152709f5bae94
8dbe76012c8ab81e900299f915e9f3caa7968f68d902476b7f7830682c28b0b2
d3727dc5ccfa58612fdb02a0d62c26227bd3b8380f9ab20cd6ff227d82d73fed
63124411d6b7988a4c88709d75c3abc1a84d6625a770c312b4f4abcc8df8aa30
6606d501c18970778a67b5642f88c69ebcb9b349bcdc6878234f8460e8e15c97
29bf702d3f7aa1fc83ae58c50de350bbb82cd90f675951734b16336384f89aec
6141e223c8c1b7766476c1965ff9e8c8f0ceab90dcc408ece1cfa32e62e4aa69
0ee893d0d4c2a49857f2504a2872a180374947cfcd889e22897654989a953015
60dad76a6061ea160a35377e046fd1dc2210a7dd6777f51d5353312652e60ac5
ab2af041baab85c4c0a415d172bb6772d6011314ddd22e4ee3690a9a7c21b11b
5afa5d6c47542f2ecd84768d61d5ffd6eabd845299b591d82f1b6e018188350c
0940d62be1eb5c0130d880828af1209f4a56833627795ae54c58c019af519da8
9febc9249c5545f76eb804d8404ada5622013c6c6080c0488ea4347f75117ee4
d31a615fe4cd6c7fd7648c05b2d6f747a34f1c516ae769b99796f0498c61200f
2bcdf15da2f78a5824f98c9309f6d883aba8196896e918c7876b55e7122fc8e1
de613b27e48fdc8259b5b62c9dc45d4f866605e7f179fb3e9feca48800051a5e
42b781d5f3b5ed6bea7fdd84f4652d41ed83b2d5fa3138bee9f021d554a392a9
97a24f52834f5da92bad082170608dd77ca505d8cd56b4b2490d1ecc08ba758f
32ad75d7c2d08a04d99e184e4bc08c4e641df257fe4c77cf367ed0a82083fd97
7d6b330a71ce28d3d399e5315de0f89a8464e1b24ec15b51baae3ea4e94202f5
e488eccec6b42087f799988df4cb685a11d1f461cf930ff79f981a3390ccb295
c81c58d1905284aa4f79c3c37cc6be77bcd2e9a1abd522dc36145eb2cb76c69c
cc9e428598563a73086d767afed8d163c1ff21e86dc2c06bbdeacc1e1bc2822e
52dfaf4f05a825c43590cf5077170edc4dedd726b03c39b49c42433e62b9a96d
afbd18cf4845206c9ceb13576f18d1e1df97c8b28dbb3507d6aa366e8029da7e
7d47b0aac570c38718f5bc40328fbb77c8a9f2e524ebbe0a502ac016654104a1
1f67a2a78f124a6c44755ad9fdb4ed9c1338f2744704fc0dade9c4635fc0be65
8448f7d27758deb221d8a808185fb2d610076b4ec617901e3b3cc9d27be7e6df
ac691af907f9463ec0d89feb0784778a7a8bf1485c6c0c6dddf3d559b60eaa11
40573e9730165ff3051a3f65bee2dfaa7a0c7f0973cc0127dfed3c99cd11733f
62ef17071010e425b1109a8a70f915cb2bb815e121bddc64bdf413a5d1b8a585
6e8b7a2e327bc559cd18f88b8fe15e70c23a1f6abfc4627f6d37d4e8a0f225f8
2de20c4e693a891661fb118ac3ca14250b4e2308300336cd14a688ff12c6438a
4dbe9b3cca9d6d1f0ebb201e4ea62f2471e5358f9dbaced5f6e116391a1a537c
e1597dda9e7e1e44c98180955fb307426dfdf22b4975e455b8dac249edec8b50
29edcacf2b80f611d65ab9430a9b40cdf16a22d3dad5611dbcbf3614e6ba07c5
74f4e237d39b8ee859b380b47c7301cec20a7c22c3e39c23b6ebed13052ae554
6eeef7abbb8806f00f890a2c7341f84ceac9296d33ca88bf45f1e068770ea775
adda015e299e180a63fe468defe371685ad8433da998e64b909eb8eb2d36d63a
baf4bfae05b146bef7a9a29924f51ab346657f39005c526bc1a177c67f1cc723
33230d3dd2cfaf87b15d2618f54f964e70b1beb45fe200bf8bde3651d5411045
cbf78594f8ce725ceeeb123d84e17bf9a75ca59ade5f6699ac52a00a4cbee610
5e3a6dfb7e10037b77e84822dab8cb67345bf46cc75cc5b3c5b83b2ded871d86
2929db5dd39b7f65ed8b3d83ac48806cff6f2c09b7590f196610584376713913
1c310e4ff056999bec22161cb9cf47e85167d0b95ba4eefc00a1af9a9380f49f
75ac383ca2024f355da8a3f9f4079cc33d4339fbd77f9b915edfc8844eb3ab69
ce4c8ff6cdcc8b8cd51be0a67ae13a01c450f91b8b6020be2884bf5f3217700e
0b729ed176d6877c19cf8e3b1e613e14771c7278a1568e598c54e7f5724c89da
c20f5e08ee62031a2c8f9a80dff5ef69fd83a3d1a222afbb6dcfe7620eff16fd
e9277129502e1f0a39cb0043627824cfd755ad386e04e7e321cb1d76621cbe9d
1c0202a7f34d792612e8022a142bb11ee4e0ad2ddb2ae0d45ed7e209e4b56543
01672ec37139611b7456e3b5372168203551f1bc47bfec55eaec8fb200c2bc1e
7f5152aac787db2082d4e0bba925b621e28692978e5f205ef90d9f808747c649
739356bbe44f7c1928d20dae3fb924d4bbff35c4df45e8f085c01e5c64694bcf
19a6933daf207b16c1bd9f54d277b6b9b762ffad39ed4f0cf418a106a14ce68a
3f436b7d5494e47abc63ee8cac31aca741b026b7375d46a71a4deb80f16801a9
7b1a716abbcbf9a19e804cf9cc64b70c101aafecf8db5ead888e96ef7a37071c
3de75b16f2da52e1420f9fd3ff1ff1b42d707e8dc916b766c34c24a005a4ef63
befd3aa70be7e6066e8fc2cc7cc9427b870766f5c099ea72beabf8f83e8384b8
eaeddd4102de908fac075e2b1e83f9aced1ab8568f4fe90e844dc2e26f31437d
c5109234941d6e898043d32e666b4b75bd5777b0bfe478c1fc701ab9dd8e0683
9a1ffcd1de0015ffe9f3318bca229cf8c400b67ac3149b22990ac3771e03c587
d0fedb546a4353c7b91afb67dad0fbcf916149b0e9955df60c490a1e471b1128
e8f3fe31789ddf1c4e3af6e9252d0efaf6419ab330479c482345b50bcc592606
766c2e0e5c3e10066887e1505b3109c9295669fed9bf82eb127489c5738092dc
60c43762e496e824c0ea2a72f63566824ad924e634dfeb9f3faa41e686270e34
7d95939bfc9cc6beffde3b13a177bc1c32840ad913ffafeded015c9170fe3f25
296918e7a1e5e4fd98499758bcf2c25d7d876ad2cfc9b66614df1fbfaab381ed
ad81c4511f3b065542faf20dfa95d947de5e16f2c3080547efe49a9e1eea6eb1
f1ef1b69eb35d7ddbe0f6a2d013632b3385b400b2da6d945bbaa2881a4fe0e9b
cdde59d4a247ef65d6fdcc515791c28ef7e17034d0911c3f3f22433fff987a99
28b31ab379ac631d6174d7d28c8fc80ae853cdceaf04825f9ddfff341e24b441
fa7f78027aff703763db9466160cca6e4bacc7023efb44a9ae9732110820ee72
63ae6dcd023b3949544706e22eebb27302543ab5154992dd6bf1f35d1d857651
3f68e1b22fa5c3e41cb92ecaac54677b1327cc8517e0fa0cb321b9229adc2fc2
261b32b2933ae841d1632726bbae8fccb5dfca5d41579ef2a087dd27d2228e23
c44b2ea8a8d8df219eddeb6c7b66c2d2293034a6ab77cee6803b1f12e6c4ce70
058b9f017cbd297a8bf7353f99af9a0e0bd6d56ff47f2371be1333ad31921cfb
31d0687d1f42078f1c21dcfad9b9fae70bb0ae4961430d7b0c174633116e8cfe
6f54c09d869ac4e2a2640311a098e758dab2d6a8b34ab429bf8f13ad8829d1b3
11913053a6757ac7a699fa8d318b25f665f94c1b8c2c6340553161ec37d99904
cf350e8f413805a74e98bab26cf16005abedfb308060db57f590b5943877d5f2
99d4d12b10b77ddb509aa282c60ca2a9f6b6379164c77480de56c9a88341eedb
76fd12bf6b21248cd2d80f3b6be1391483130040ad9e1f597afeb5d72c1327c1
7de5aa9c94068ca020cf2702434f160ba9f02707ec01c4169b087139e074d503
a153e02d62fab1d8d97021f66cffa2fdca71447d78c9a2b23b371b194c9d8bb9
c0136bc40e3f3e94c2101768ea3362f93104a9720d7d504ed3c152483dcbc9a5
9dedb6b6c7e2bb2bd95b467c51404886d91398ccc21cfd0f4a3eb331e2330698
29205f0c9e2e33b00dc326cdff263ebcba9c2de1ded17fa005327065d1c257d9
a83410fb6882bc355355380cbc23477f9dd4247b86a50f09f8c96334705d3a06
58599b49a5f47666026a7e5e5b26d3115ffabe57227eec9e257b2f2180583eba
66416b0fd192515f6c63de74a8692dd8647703a182817b8e930b43ee7636e54e
0c0aa72db52b42d53ee918e2ba847d4183f819dcf3d9d201813975e8b384636a
de486dcb2584b362e613a14fca86bc5a292d26b270adfb9eac38140d9f51c0dd
b93e26f44635015d8a99a67852b33f4808387dc2ab8332be42ef1993b0be30cc
851bbef12705823dc4f07eb681227ebc28e716a897e5a96fc02cd10b2f085c82
590c9bf22fbd798be3c05258f6062d7e1754de443ee1093a1912b6311476d677
487b7cae7ecc62a3149068392f4803617526b625f876060940334f5b2b529a1f
b65cf8783fba63a327b7bead9d9ae6f258983b3879b64a4428afb2780819878f
000437bc82d823a501d417feb140976417b30b8c396dba81ea397058de436f24
cb425722c977e1c85658e4aaaaa843bcd3d519deac78295f0e8269193705a6ec
7a4265d57b11a39a6293ccfca283d568fd54bddf5fffa7746b3b3ff07ecc4a8e
cf3907c7ee28516ca10cdaa28574efe807bee72a1c8bc18252fa143d00db8e4a
bdb99a46082c9fb6c165303d91183aaf673f8047b901f681b4d14d83961727f8
dfb41f5ad633b420141558ed159427d49ce6a7e61beba345628f981659320edf
97d8ec3f65bbe4ff6f873d62e0e6e0e76db07eeb7776c058b29604d3a796dbe4
ce922da26532421c1f62787aa4ecce0b0c810eb755e9ce44344de053ad9c50e6
7d1871fa91c9ce9aba4ae49189993b1decb2e1633298db2ccf603b828d1f2e4c
d34205c9b5929f2c3730486d6a743e92635095838f3cfa2c88a6b79abc3d33dd
5aaa45d2ce86ec78088bb182f748ab7e5c688c42f4824d2d1a174bba0a073dc7
cc72944e301f24bb48017bfceb30bc4bfb0f10136a621d8e01b2d3c5d391c854
800229f5677c4b6b084678c3ae02581d9ddc1b1c2cb7db073ba14da4393e2fed
716af8e9603fe603aa10797a8252adfc86cccc4fcf0f95de858f882636a068c4
096a210659261fe3a037e8ab54a8feaf6fe8cd5d9f8f56af39303332dd717f1f
b2d8378846ed2ebc9d468c37ba2665246810543d870f8c4992c5d737df1dbc5d
d06c88ac7795fcbd447eddb0270281aeef9135bde7f5df0862acdc1df04932c0
d2ce95a0db15d377cd08bea7c8c0766ed584e4f8f4b618349e3e7861ca8924f9
e360a606f5bc6dd35cd8ea11c1d00e2d0b2d06c7a1f096bf0e3af65324d1e459
98b460e0b0b775ac5c59de16fe95cef86d7e3b13d7dec5b42e04be2f0963bcc0
98f4026e3763210a59be08ff38a250c0852356a0f1fef5fc2f83d9311033e22b
d0717b52de648e0323cc642e7ba9a7e9f6a199db447f7ee22ac0851d287c07a4
7d4978a8869326eb58417ef19fcacce190588b8af050a612d1fbc8476059057d
aca9cb3576610f82a5600522cf0f214037bc7f7d486baa0db8d0eac146086237
e20479c93b1a58fb45cbc0d33a6ac7a1cb2a7af61e96325d024b326280895696
0be83299f5f89f5371b2e55842471aefba9b7bf6dac30e69cff8e3f1b955a165
1d1d0b74596eb586815d6d127a1a09dbaec4bbb196e67dbd30d0d813a61bb10c
4f340aa6c7dd6eb3e98f28b6e9cf92e8ea5496925af076aef0045a154c119a05
a7615044c5dcdff7943017af96540257e067f7f97cf146541157090c4a587669
3606daba416448441373bc2d9805d58f829a40a7b4b4d5bf0d2c2792891a5277
efe372b5333243a17552f70aa13ac7152189c27f4643b4e8d2d26a80f05a6d1a
2882409bc50bae4219e754c577e4e356f522c55d0e30ffcd843b1b2d19290121
e3b69eae4c8c50b4326349f90477ec6cb948ff5bf829a52dd041d8a0e8abe06e
aeccce4509af5b23b827c78883c2a88abeca681dca94d0f5b483d0fd393a28f9
f9e6d37bc6dada5fb69741270a402fa8a8eb88c26c39fb37402068aba917bed3
2e2f7b8cc09744ced4bb89aed8a2ffe51912e0fcbad2f1f19f804aadca70448a
82eab38407efbce31afe65a1384e60d49434b5291e7867ae0356080459738764
6cb2d5785a9062ecebc9c65cd39c3641f430b06b1edb448611185b60c88a7e8a
2dc43145cb7afdb382b668485587357fd117d4f16076ddf5e7039183566c2ead
3c804f96949cad98f5005bf724ca19ece0619b9cb9adb28e4ac8886a9255c237
4a79793a0fb5d4f3b8115f7a397c727923e41c4ad68c50881ce051dc7924bae3
c4b44852d578e98314df4a3a82b3a2312b2abc89c1e308f93f607c785b79198e
2894c0e2957784826b983be9c47f6ff084a442a8575f8afe3ddf9ebaaa806483
fb4f418eff486dec19cdf8943e0f2aee11d1de9bc5b46b1e6e01850be82f5453
07ed4e597f77b202b71da3a0495a42e7ef548e8fcd0e94ff9ac50ea8410b6e3c
657529a0e2d932396efb12673209f7c39f44e4c93c0ee49da7718bd13d13901c
83c6805ac3510df67f81ba8b5b00e1bcc03ac2222909c4d58480968e3a121b58
f0763c40644933301bbabf68c276e078e859c1b7d2f3d88b20669a85487650e5
98a5e8d3935d26a3ee4667839193b80ded1e0c715a7b53e1b65427387fb794ae
c65873990fd27db6cdc95a3a44a639c72c681ca1f3218319c412da3565dcfb56
daf5eb135b932c8f0fa8c4bbbc6b94c309792b32fd34b711e896f2b84f266286
d39c7675e8bd15e8d77cbebef89f12b3d2fbc5f8e248e1c0ea0421e8644ada17
59a5310d8d6365ca6251aabbb44c92034c199e57aeedecd4803412fa3b359a68
6e3d2bde6de40dff3ec0b9a4c142ff40c23883afed4383f3894d190b7c460b46
e369f1dcd48d608d189a00109adecd10409328e668dec4465760d1e85ea4bafa
09f5c79baab958f6ea1ec5b3a5ce7c7b1b57c37a3ca31e36139cf9b608676c5e
555213fab8a6abbdca85a1de017e81911612c6d20045a6fd3f966bcc4ffab336
796cd9c5882d9ff2b7c41414af1beb80385a5e9a2cf9af6da97a95a65ba72ab7
8e75b922d20a1a9585916932c9767a843f21f6efe1bce336de4ea4811aaa5158
56ceca2d191e4749b69123cdbf0d8058776f0ffe697faf5f4a0a313faa9ae1a8
72cc1e004ec369a428ccd68ad726bcdc46a51bcf111bae3098b63cf1c6d49850
647216db5847494a9bdca749c91259bc3852c50d04f1e769fdb325c882c74f2f
6a2a8f511543454fcdedccb564609fc422722d3ed4d18c7478905e5737db059b
f88595c9aa4ea71b7d6098debc8614d854ddd2c6d133119c7507de0e44952169
dac56408fec0d2add3bc111900051a70f22284ca716ec297e247ba874bbf4d37
2b8d6d1ebfb5f1f75fd8792766efd6cec23215c0f2c673122eba061c2ebe59d8
7a2e7ff6ab927cb79e5d8f308e7416c96d12745506cf8dd7f3521c0f7dea45b7
e2d39db6a4413a8ae9f146b36cdbc51e040af231e40a32a5d4522fcd85a74efe
7a8cd98d9ef6810297fb12ea3a65abb0e6c0809e5eef76dc9c273d0d49b94f9d
31ffed5568495f6f69f2a47396e8f21c913448ffcaf2eb13dadc39932cd1d668
2665867f6f1a4184e80aae677f322cdcd7967356fb40822f5ca467c569869da4
c73764b9448565da760c4e5551e729b15890607ef2496aba3d5e301aea9f9611
044ab6d047fa85dd7d048bb71c3aed0e7d82814bd4d085af82af04e7e4aa9a15
79379790099b99ef1b889eafd8e3e0bceb7deee092dfaf4be643e132701d0a48
b3d531dc50cc1ea68e9160a1bd1450068b278ba078fb68e838f7a3118a329872
5eb177a6864e66f6f04197bf8229eaa1a2b26b5e644e5f7656cc742bb50a1077
58b38ac7f6fa449c24963c900b245b9572b8a8484007da5b27f1185037c13dc3
394a16730fe037969b99ebb9691b42483d296875d9d72a19acf2532566748171
1add32177b033bf54d48584d1029cbb15057287cea1486595cf4022a9cad4d78
d11e3576ddc39da98566970f2a6832f0bdf7f1e96355d7e73da1fc4cb8fe57f5
34e50460002660eda185e90d517139d057517245520ad80d6cdf44fe3b523df6
e7837af43363c800d2b0eb199e6895a622c4f7601a9674b20d252042004cf104
6a7f937876af6cb2cf9525502304b6cfd4504ed69950b3fabf233a8d2c860ec7
fe97299f44027684d17cdae94dc0742494c9ead7d420a7a198014dcfe102e551
a8b27445c6c03f83b97fac70e81c32f60815664ec6af4ae73f402295325a0fc4
7e4d8baeefeae5bae9b432dd1f7ddc94ca7a63909af11501b2d62a1d73226aa6
549b5bf2eee9d7a5f72bddb558b42652087a0a2f735954e26ee44817836b728f
53aa912e7fad7eb74326b8b2acd6012006e4a685590781ce7376f98547cdfe35
8f6e979deb17ee93ffb96afd142489682d915fcf23b704fcc7773a779fb95add
563810f251fb75f31ef1e548d87a08417c3cfcdf89cfdbd5394413b185d62bfc
aa26cb20bf7289da5527cd2586f654c4ef4ae3d6edca309ac05ebaf5d8403177
967870d040f3b11e9e5ca700649bf8496ae8df83379c2d2f88f93cf55cc0fa4c
0d5ceef97c4384f55c84ac20ea39354adb208a651834d9a34834cef1e5c1313a
10fa120998d57b76381de0dcaf3dd4014c3de42bc729a907139b2192c1137c4d
0575b3d4f3d1a1f54fdc96938f8f7fe9bbd9f42468e2bd0229d223423eca2954
0bfea240435e6a581747878646e03efcca1573651210021f2db8d563a450b87a
6a1f5b64f004021ee156baee404ce20d687b5c211145c2411c1d287ab2341cd8
7c05c804f8bdf0a4b204c1bf9250b8ceeb446452bf83d75f1167dbcdeaa38d4c
ecee016d5e8a3bbd27354ff87d9bae62ec52f2be81c53b40c14e0d594af1f8b4
b281b5c5fcfe4eeb97edf7aaec26ab8f0f896c9c46e23b205da8ba568eab6a16
4421dae6d5d768bf35b79a2ac25b84b81236ad73bbbaff64cd6bbf634acbf2aa
32babbb4246b1fa275b86d5e41575d40e6b0eda4bf43c881bb0effaac8a9afaa
a0b30b8e1e089065c7bfc36588008d07281ac6537cb419e360ccd057fa8bbd25
86415581fd1da8b6cd2d1681d8a8dea46e11668350a86ceea3ab151472485ce2
a34c89cdeccbf6915d189746c8e91e4cd077b5f09f18c1d46e1764d712ea917b
e6c0f0ec03760afbc32308039b8cb5e9c663833c360e9d8d2cd803c34bf7e79a
46ae189ba19ea8f2f2d025ec7605261eca33e0940c0f8b7e61b7688d69b30c14
fbcc8c071369dbf13b62b37ad99fa9275074433532670a72d8356c2a1828fad3
c22b1e2e04e4f132efb80c2f31b4ac582b06648717470db5dc5619292be8d879
4336de6a92a899d6c419d8aec1aa02efe6915da795c23321f62ba2e137a4f6ec
1f762a4dc49fdc9c5e7faa0d381d432cba60cb7043ed2cf96ffde8430a2ca6b0
ebdee8f66989b03f00220581cf9b908f039c1caa236fe57af6b1ee90c535b8a6
f7315a334b434e328a85b876074359d64420d2bda69694f42970e3614ef753f1
49f993c3026784f15bed0bd81541b2f3fdc24176c9f53827eec824fdea765ebd
60b5551c1eb85d5656c3b29d0d2bb9a3c49f98f08b585c167ff98f43f4b68fb2
198623bc0d887e5c57cb56f7ed2fc5e8745d81e27a872361b923def87db48b4a
f4687708e10d09afe87bc027616d525482ca8ac20c58bbd2611a70279a3baad9
d51f8c961560aa908ab5eeb02107454f55a64fdcb9b77e7d94fa9a9672e943a3
cb427e5150ef015c72d94a07707af80a21cc3c83817b8c3a4cabeefe254fd860
b6ec7247686415ad395ef5e7a8c44604103d8803f40267a9d13110d9e2ffd829
8f958b5160ac4df7d44f1964f267cd4448c1039a57839290ad74bfd3eff3b177
c659d16cc83df7458b65af12cccc960cbecc9a66cf6002c282ebdf747b8d63b6
48c62817693979e2037a1b63b7551916df974994a7686285f96ead947f016c34
1a9f031fa548d0e56dfceda52067c2599be318c2d239e8a0107ad1a339999a43
ea39620fce9ca2d9126e6bb04966cf11e9637506db08186541dd4e6222cc7f73
49e032aafd3fdaccbe405097ca9008ad2e9af9997ca2aaffa1984f101ed446a6
21dceacf321f2c36666bc9caf77480673fccceff7bbeb6ec64ae8eaf1be0a608
7cbeaff223b7cf7501dfea52885fb9cbd5fec375968daf15276265a8262d0401
8e6ec60e22259da2c3bcd8afb01ed078edaa5d6d0f3bf06d056a489cd2279dde
81451723aae95ec2f45877fde8f417d2a242d06ba57cecdc9090b4db059e1337
df50307e4ea9ec9c100fe65a15cb413be48b9c0f0b5c3a8cc15b225770c1d9e1
f8f94c397ce81d36bf1747ce1cfc1693528171779a8c64951f8ea96e646bcc10
f948cb8810090c1d0c3ca42b8e3d96c7388f4a0d59adfcc8bd6b74ed1ca1aaa5
5546448a4292bb01b3593ab5afb08908d9239b093b8be553a7737ff33db500db
2ab8773511f3df03c78841a2dd2468c5d1b4f6687c0b563c58e97b15ccaca994
cd83a25bc84b7def2981e9712e3929390c69d67d4c95bc4f9e2a9dbaf2b918d6
76f88f2687007845471607925d5135bb90e14a33769ef79695257cfcc49a783e
049bf5a2ddf25896c9e924cc6f2196197a3204fdcaf02b1394044071fb82a9d8
b6d789f75837259efac4be34aa815688074e6002a2177b6c081031380d1234bd
515d18cee518f2fb827773b14a90b13e7b547370349c685b28f44bb15f997cf5
bd92e1fa1ad0affd3dd08ceec3786264d08de09a2891afb20cbe50da39052223
0ec0d3222c1a7af2a149cd37b844e1118666583a2083c2e28ab0e2ba035c505c
bd0f521a7767c61a4cb9ef061818caa5d2a692aa30bf272bd193d06b5ed5fe16
fe37e3bcbb8438ee2a32a190643b419cf1010d827934023ddd6caf6ae847b1cb
6b226c47ab9ebf69e13735ed611fa47105a00a864501ea849a9f6736f98338e3
99ad0c82f1b0738a9b39174ad1feec7c5f36f1b0709fd45d451a961dabaebee8
b788fbdf6f50662de40dddfa4b286a1512b48d80fee4e1eb9e575daf7688d3fc
6686146d714c26bdbfaeb4e3722af2d2ba6c0e1207d02529b4a3494a75d893fd
2d13774b66affa7b327ef41c237b35ff9025e3cfc4cd23bd5e6a7de74f571919
91b6816253ab5570d24e6879c25821ff08c79d3f6f47e99e1e06d98f28bde7e8
fbf7ab535ea3467e53509aac1e3312fd0469e4b3306d92f47900a9d61a690f70
8bbeaca79fb5b1f88f8db23f1b281bd3bb27eeb56e997cd5ed73f65029abb3e9
535332d5ce99a0837a80869200cbad905eb787f8c93497effa8af8066e4786bd
f600ed5c33872ad15b4e1be3d166c855d6842696c7a411459882409ff922702c
1729db7fbec3efc367d9ff588b2d19be45e9e74662010e825646396815b0afbb
3cf491cdbdcfef785119fac196e57462b2e70ba9b80609a75db958b6d30b0006
e77570e59cb2d53ac5981e062cbc7e7812b33942bf93760257a2b12e2d76da88
7e64730fa6659d0c92306fbfeb6139869b1427d7b4360ee1126d4a0e224e5c32
64c612ad0129de2da5ce9daa9cb24c849c691cc73a1df8b26498527d33f063da
ec70b905b15703c016b95d16b56b3f3102db6e421411b9248d4aa36a60afe9e7
1efc47b81c3c9409ad15816060e44826a86e1570b3ef6f47c63aa3a8001083a0
660069dfe5789b0c191718461ef3394f2adf019f2d65a42d43a1baf3ba1c8ef7
55d9f587e28f47b73c0c4f8e557db47d7fe160801508b326a14684eb9ccb77d9
d25f5af57a5c7a7ceaf4c609dd20c1be3f80c764107322fcb90890452b395cf4
0e4d7fcff33af028f98ab963e372684e84df6c1ad8a4c986d3b3e0759977d9c6
66c54485d5f70638b985b2814ed137542cbf9f88abfb2abac8cb72546625259f
280852c82a92f9de303379323032eda728363f5a39d723a40adff75c262d1228
02a543e8fe6dbdf1fee2019be4aa44b9ca429c11587d4f003b239eb11bfaa4e8
07968ec845ad7e79548c6c56421f85298d43cdb03d0235004f7a75d73fff3e35
4b2668c5a6e4690cc32c8a331e34d88556897fe22b657030360b6f470d48be89
cd9ff4f04889c30c04746ad3675675958ff50e1b75d1b8faee5c1b6e1ac04917
6ea4d481c3a7f2cd02aff07c894da2f7167aa261d3e6e610391340ece83450d4
bf2ca41a5d80e554d44e73c1431d235a7a620c3815856119c7e2e4381148676a
89e8e1229736de93f12116a7c62fe1925f60a800d5741f404fce761009541cd4
c7a88f60d0edf099f67238b6ad37dbd50b8a3121ea778aacb8b00d17da7470b1
7e45014982bf74cba87c8d2a5470655df7059c06232da10ecd2d755b4b92b177
970d886ae67e7475fa89f12ecbfa708bf5f120f38b2b3c2b4e2b1ab9d02a93f9
4351020c0cf1ec4a9fae6f8e49baeb8f2076dc55de84d940c40513c15e225310
""".splitlines()


def check_displays(typ: str) -> None:
    from hashlib import sha256

    lines = re.findall(r'^#numberedeq\("(\d+)"\)\[(.+)\]$', typ, re.M)
    if [number for number, _ in lines] != TAGS:
        raise ValueError("Missing Typst display")
    for (number, body), expected in zip(lines, TYPST_DIGESTS, strict=True):
        if sha256(body.encode("utf-8")).hexdigest() != expected:
            raise ValueError(f"Typst transcription changed in ({number})")


def typst_check(typ: str, locations: list[str]) -> None:
    if re.findall(r'#numberedeq\("(\d+)"\)', typ) != TAGS:
        raise ValueError("Unexpected Typst equation numbering")
    check_displays(typ)
    targets = re.findall(r'#link\("([^"]+\.lean#L\d+)"\)', typ)
    if targets != locations:
        raise ValueError("Different Typst proof references")
    if re.findall(r'#graphic\("figures/([\w-]+)\.svg"\)', typ) != list(FIGURES):
        raise ValueError("Missing or reordered Typst figure")
    if re.findall(r'#graphic\("verification/control-([\w-]+)\.svg"\)', typ) != list(CONTROL_FIGURES):
        raise ValueError("Missing or reordered Typst controller figure")
    if re.findall(r'#graphic\("verification/((?:network|calibration)-[\w-]+)\.svg"\)', typ) != list(CIRCUIT_FIGURES):
        raise ValueError("Missing or reordered Typst circuit figure")
    if any(marker in typ for marker in (r"\$\$", "FIGURETOKEN", "VBAR")):
        raise ValueError("Unconverted Typst content")


EXTRACTS = (
    ("GravitationalEnergy", 22, 31),
    ("GravitationalEnergy", 35, 43),
    ("ConservedSignal", 68, 78),
    ("GravitationalEnergy", 58, 93),
    ("PredictionEnergy", 76, 98),
    ("PredictionEnergy", 124, 127),
    ("GasFromTracks", 43, 59),
    ("Rate/Scope", 72, 85),
    ("Rate/Directions", 136, 140),
    ("Rate/Bridge", 40, 65),
    ("Rate/Solution", 43, 71),
    ("Rate/QuantumHistory", 70, 89),
    ("Rate/Identify", 30, 47),
    ("Rate/Physical", 40, 54),
    ("Rate/TwoScales", 24, 45),
    ("Rate/HalfLeaf", 95, 101),
    ("Rate/Minimized", 65, 76),
    ("Rate/OptimalPair", 65, 70),
    ("Rate/ExactVisits", 68, 72),
    ("Rate/TwoRods", 50, 84),
    ("Rate/SharpConstant", 77, 88),
    ("Rate/SingleSignal", 80, 87),
    ("Directional/ScalarRicci", 38, 46),
    ("Directional/NoGo", 26, 33),
    ("Directional/Arrival", 73, 85),
    ("Directional/OptimalTime", 24, 33),
    ("Directional/Histories", 25, 31),
    ("Directional/Histories", 37, 55),
    ("Directional/Cauchy", 20, 33),
    ("Directional/Lengths", 92, 98),
    ("Directional/Gains", 23, 25),
    ("Directional/Gains", 34, 50),
    ("Directional/Gains", 66, 73),
    ("Directional/Calibration", 93, 98),
    ("Directional/Calibration", 42, 45),
    ("Directional/Noise", 53, 55),
    ("Directional/RodExperiment", 38, 45),
    ("Directional/Screen", 52, 56),
    ("Directional/Ledger", 85, 96),
    ("Directional/Total", 32, 45),
    ("Directional/Total", 47, 62),
    ("Directional/Total", 64, 70),
    ("Directional/Revisit", 54, 57),
    ("Directional/Revisit", 72, 78),
    ("Directional/QuantumGain", 48, 53),
    ("Directional/Pauli", 75, 86),
    ("Directional/SharpInterval", 49, 51),
    ("Directional/MinimumTaps", 36, 43),
    ("Directional/QuantumChain", 38, 48),
    ("Directional/ReadingChain", 81, 85),
    ("Directional/HopfSweep", 56, 70),
    ("Directional/PathChoice", 39, 43),
    ("Directional/Einstein", 59, 70),
    ("Directional/VacuumUnique", 54, 58),
    ("Directional/VacuumMeter", 37, 43),
    ("Directional/TaubJet", 79, 81),
    ("Directional/Unbounded", 40, 45),
    ("Directional/Unbounded", 31, 38),
    ("Directional/VacuumPair", 51, 54),
    ("Directional/Physical", 41, 42),
    ("Directional/MatterBalance", 38, 47),
    ("Directional/MatterHistory", 19, 25),
    ("Directional/MatterTransport", 81, 85),
    ("Directional/Laboratory", 21, 31),
    ("Directional/Complete", 38, 54),
    ("Directional/StaticUniverse", 52, 59),
    ("Directional/Realization", 38, 57),
    ("Directional/Crossing", 52, 57),
    ("Directional/OuterMeter", 42, 50),
    ("Directional/EndsPair", 45, 52),
    ("Directional/Power", 20, 29),
    ("Directional/BalanceTest", 61, 65),
    ("Directional/PowerMeter", 38, 50),
    ("Directional/Critical", 69, 72),
    ("Directional/Extrema", 24, 28),
    ("Directional/Extrema", 69, 76),
    ("Directional/VacuumDrift", 52, 58),
    ("Directional/Synchronized", 22, 28),
    ("Directional/MovingPair", 37, 44),
    ("Directional/MovingPair", 46, 58),
    ("Directional/ScalarJet", 46, 57),
    ("Directional/ScaleFromTime", 39, 53),
    ("Directional/TemporalMeter", 24, 39),
    ("Directional/TemporalMeter", 50, 55),
    ("Directional/TemporalLimit", 20, 28),
    ("Directional/TemporalLimit", 30, 49),
    ("Kasner/ThreeGains", 22, 28),
    ("Kasner/ThreeGains", 57, 60),
    ("Kasner/Rotations", 55, 57),
    ("Kasner/Frame", 62, 66),
    ("Kasner/Snapshots", 40, 45),
    ("Kasner/Snapshots", 57, 64),
    ("Kasner/Moments", 55, 61),
    ("Kasner/Signals", 38, 42),
    ("Kasner/Signals", 57, 62),
    ("Kasner/Foliation", 44, 50),
    ("Kasner/Plane", 32, 35),
    ("Kasner/Plane", 59, 67),
    ("Kasner/Meter", 21, 26),
    ("Kasner/Shape", 77, 80),
    ("Kasner/Meter", 58, 66),
    ("Kasner/FlatSweep", 32, 35),
    ("Kasner/FlatSweep", 57, 66),
    ("Kasner/Area", 73, 79),
    ("Kasner/Bounds", 45, 47),
    ("Kasner/Bounds", 57, 62),
    ("Kasner/FirstPower", 33, 39),
    ("Kasner/LastPower", 56, 66),
    ("Kasner/Indistinguishable", 32, 42),
    ("Kasner/Indistinguishable", 44, 53),
    ("Kasner/Uniform", 50, 53),
    ("Kasner/Precision", 20, 24),
    ("Kasner/Precision", 54, 57),
    ("Kasner/Modulus", 79, 80),
    ("Kasner/WorstCase", 28, 32),
    ("Kasner/WorstCase", 37, 45),
    ("Kasner/WorstCase", 22, 26),
    ("Kasner/WorstCase", 47, 59),
    ("Kasner/Conclusion", 26, 48),
    ("Intrinsic/Nonlinear", 40, 43),
    ("Intrinsic/LocalChange", 37, 40),
    ("Intrinsic/BlindPast", 46, 50),
    ("Intrinsic/BlindPast", 65, 71),
    ("Intrinsic/Environment", 60, 63),
    ("Intrinsic/Flip", 67, 71),
    ("Intrinsic/Compression", 26, 28),
    ("Intrinsic/Nonlinear", 64, 67),
    ("Intrinsic/Similarity", 47, 50),
    ("Intrinsic/Cells", 70, 74),
    ("Intrinsic/Cylinder", 55, 57),
    ("Intrinsic/ReferenceGap", 75, 77),
    ("Intrinsic/OneStandard", 69, 76),
    ("Intrinsic/Work", 33, 38),
    ("Intrinsic/MeanLength", 46, 50),
    ("Intrinsic/Forecast", 53, 62),
    ("Intrinsic/Endpoints", 51, 54),
    ("Intrinsic/Noise", 44, 49),
    ("Intrinsic/Spin", 61, 65),
    ("Intrinsic/Uniform", 61, 64),
    ("Intrinsic/ReadSpectral", 53, 61),
    ("Intrinsic/Integrated", 50, 54),
    ("Intrinsic/Nested", 62, 63),
    ("Intrinsic/FiniteRelay", 58, 62),
    ("Intrinsic/BallRead", 62, 70),
    ("Intrinsic/ShellLaw", 74, 79),
    ("Intrinsic/EightCaps", 102, 105),
    ("Intrinsic/StarField", 50, 53),
    ("Intrinsic/Binding", 62, 63),
    ("Intrinsic/Infinity", 56, 57),
    ("Intrinsic/SliceCost", 60, 62),
    ("Intrinsic/Sky", 60, 64),
    ("Intrinsic/PriceBand", 59, 62),
    ("Intrinsic/Tidal", 77, 78),
    ("Intrinsic/VacuumScan", 71, 78),
    ("Intrinsic/Layer", 59, 62),
    ("Intrinsic/Layer", 142, 147),
    ("Intrinsic/Whole", 57, 70),
    ("Intrinsic/GainMass", 65, 72),
    ("Intrinsic/DustSpace", 71, 71),
    ("Intrinsic/DustEvery", 35, 40),
    ("Intrinsic/DustEvery", 51, 58),
    ("Reaction/Contrast", 40, 45),
    ("Reaction/Rate", 51, 55),
    ("Reaction/Gains", 64, 68),
    ("Reaction/Five", 59, 65),
    ("Reaction/Bridge", 21, 25),
    ("Reaction/Flow", 44, 50),
    ("Reaction/Constraint", 26, 34),
    ("Reaction/Vision", 75, 81),
    ("Reaction/Pipeline", 44, 52),
    ("Reaction/Rank", 49, 57),
    ("Reaction/Anisotropy", 36, 44),
    ("Reaction/Power", 41, 45),
    ("Reaction/Preparation", 77, 82),
    ("Reaction/Torque", 64, 68),
    ("Reaction/Obstruction", 29, 33),
    ("Reaction/Universe", 44, 48),
    ("Reaction/Pointwise", 59, 65),
    ("Reaction/Orbit", 71, 73),
    ("Reaction/Closure", 37, 40),
    ("Reaction/Closure", 79, 82),
    ("Reaction/PulseTensor", 62, 70),
    ("Reaction/Rigid", 39, 44),
    ("Reaction/Correlated", 34, 38),
    ("Reaction/Transfer", 32, 36),
    ("Reaction/Defect", 42, 49),
    ("Reaction/Backwards", 71, 75),
    ("Reaction/Unbroken", 44, 52),
    ("Reaction/Bell", 70, 77),
    ("Reaction/Projective", 52, 57),
    ("Reaction/Star", 71, 79),
    ("Reaction/MassSource", 65, 70),
    ("Reaction/CloudLaw", 46, 50),
    ("Reaction/NoEdge", 63, 70),
    ("Reaction/TailTest", 38, 46),
    ("Reaction/Supports", 65, 70),
    ("Reaction/Replication", 42, 50),
    ("Reaction/SpectrumLaw", 33, 36),
    ("Reaction/SpectrumLaw", 58, 66),
    ("Reaction/RegularMotion", 31, 37),
    ("Reaction/EqualJets", 54, 60),
    ("Reaction/Threshold", 32, 39),
    ("Reaction/Sensitivity", 41, 49),
    ("Reaction/Signals", 26, 30),
    ("Reaction/RegularPair", 48, 56),
)


def check_fragments(text: str, root: Path = ROOT) -> None:
    """Check every printed Lean block, including Unicode, whitespace and line breaks."""
    blocks = re.findall(r"^\x60\x60\x60lean\n(.*?)\n\x60\x60\x60$", text, re.M | re.S)
    if len(blocks) != len(EXTRACTS):
        raise ValueError("Missing Lean source extract")
    for actual, (name, start, end) in zip(blocks, EXTRACTS):
        source = name if "/" in name else "Gravity/" + name
        path = root / "formal" / "SymmetryOrder" / (source + ".lean")
        expected = "\n".join(path.read_text("utf-8").splitlines()[start - 1 : end])
        if actual != expected:
            raise ValueError(
                f"Lean source extract changed: {name}.lean lines {start}–{end}"
            )


def supplement_counts(report: str) -> tuple[int, int]:
    """Reconcile group sequence, number of residuals and terminal PASS line."""
    groups = [
        (int(i), int(n))
        for i, n in re.findall(r"^\s*(\d+)  .+  \[(\d+)\]$", report, re.M)
    ]
    totals = re.findall(
        r"^PASS: (\d+) groups, (\d+) exact scalar residuals\.$", report, re.M
    )
    if (
        not groups
        or any(i != k or n <= 0 for k, (i, n) in enumerate(groups, 1))
        or len(totals) != 1
        or tuple(map(int, totals[0])) != (len(groups), sum(n for _, n in groups))
    ):
        raise ValueError("Inconsistent supplemental counts")
    return len(groups), sum(n for _, n in groups)


def printed_counts(text: str) -> list[list[int]]:
    """Extract count columns, excluding the axioms row, from Appendix C."""
    section = re.search(r"^### C\.1[^\n]*\n(.*?)^### C\.2", text, re.M | re.S)
    if not section:
        raise ValueError("Missing Appendix C")
    cells = re.findall(r"^\| [^|]+\| ([^|]+)\s*\|$", section[1], re.M)
    rows = [
        [int(n.replace(",", "")) for n in re.findall(r"\d+(?:,\d{3})*", cell)]
        for cell in cells
    ]
    counts = [v for v in rows if v]
    if [len(items) for items in counts] != [3, 3, 3, 4, 18]:
        raise ValueError("Malformed verification counts in Appendix C")
    return counts


def match_counts(expected: dict[int, list[int]], root: Path = ROOT) -> None:
    """Tie the printed results to the counters from this run, in both languages."""
    for name in ("paper.md", "paper.en.md"):
        printed = printed_counts((root.parent / name).read_text("utf-8"))
        for row, values in expected.items():
            if printed[row] != values:
                raise ValueError(
                    f"Live results differ from {name}, Appendix C, count row {row + 1}"
                )


def check_end_signs(article: str, english: bool) -> None:
    """Check the words in the sign table as well as its mathematical labels.

    The tail of the radial contraction has sign -b, the angular
    contraction has sign b, and so does the coefficient of proper time.
    The proof of those facts is in DilationExamples.lean.
    """
    part = re.search(r"^### D\.7\.2[^\n]*\n(.*?)^### D\.8", article, re.M | re.S)
    if not part:
        raise ValueError("Missing D.7.2 sign table")
    signs = ("Negative", "Zero", "Positive") if english else ("负", "零", "正")
    mass = (
        ("Negative, decreasing", "Identically zero", "Positive, increasing")
        if english
        else ("负，随时间减小", "始终为零", "正，随时间增加")
    )
    expected = [
        [f"$b{op}0$", signs[1 - s], signs[1 + s], mass[1 + s]]
        for op, s in ((">", 1), ("=", 0), ("<", -1))
    ]
    actual = [
        [cell.strip() for cell in row.strip("|").split("|")]
        for row in part[1].splitlines()
        if row.startswith("| $")
    ]
    if actual != expected:
        raise ValueError("Inconsistent signs in D.7.2")


def check_cycle(article: str) -> None:
    """Independent rational check of both events in §§30.3–30.4 with G factored out.

    This guards against matching transcription errors in the two editions.
    The differential and geometric arguments are checked in Lean.
    """
    from fractions import Fraction

    part = re.search(r"^### 30\.3　.*?(?=^### 30\.5　)", article, re.M | re.S)
    if part is None:
        raise ValueError("Missing scalar-cycle data")
    compact = re.sub(r"\s+", "", part[0])

    # Derivative of (49) at a multiple j of pi, where every sine vanishes.
    def speed(j: int) -> Fraction:
        return Fraction(8 * (-1) ** (2 * j) - 3 * (-1) ** (3 * j) - (-1) ** j, 128)

    first, second = ((1 + speed(j) ** 2) / 2 for j in (0, 1))
    gap = second - first

    def mass(q: Fraction) -> str:
        return rf"\frac{{{q.numerator}}}{{{q.denominator}G}}"

    expect = (
        rf"a(0)=a(\pi)=1,\qquadv(0)={speed(0)},\qquadv(\pi)={speed(1)}.",
        rf"M(0)={mass(first)},\quadM(\pi)={mass(second)},\quad"
        rf"M(\pi)-M(0)=\frac1{{{gap.denominator}G}}.\tag{{51}}",
        rf"E_{{\mathrm{{var}}}}(\pi)-E_{{\mathrm{{var}}}}(0)=1/({(2 * gap).denominator}G)",
        rf"\tfrac12|M(\pi)-M(0)|=1/({(gap / 2).denominator}G).",
    )
    if gap.numerator != 1 or any(compact.count(item) != 1 for item in expect):
        raise ValueError(
            "Incorrect scalar-cycle values or signs in (51) and its bounds"
        )


def check_rates(article: str) -> None:
    """Check high-impact transcriptions even when both editions share a typo.

    The comparisons bind selected earlier formulas and every equation from
    (169) through (877) to this edition. Lean handles
    the implications. Recompute the two visit gaps here using rational arithmetic.
    """
    from fractions import Fraction

    tagged = {}
    for token in FORMULA.findall(article):
        if token.startswith("$$") and (number := re.search(r"\\tag\{(\d+)\}", token)):
            tagged[int(number[1])] = re.sub(r"\s+", "", token[2 : number.start()])

    def frac(n: Fraction) -> str:
        return rf"\frac{{{n.numerator}}}{{{n.denominator}}}"

    v, w = Fraction(1, 32), Fraction(3, 32)
    s, t = (frac(1 / (1 + x * x)) for x in (v, w))
    gap = w * w - v * v
    high, low = ((2 + sign) ** 2 for sign in (1, -1))
    expected = {
        55: r"O_x=\inf_{C\inV_x}\sup_D\{2L_2(D)-2B_2(C,D)-Q_2(D)\}",
        56: r"S_x=\frac{I}{1+x^2},\qquadO_x=\frac{x^2I}{1+x^2},\qquadS_x+O_x=I.",
        57: r"(2S_x-I)^2+(2D_x-I)^2=I^2.",
        58: r"x=\frac{2d-I}{2s},\qquadx^2=\frac{I}{s}-1.",
        64: r"\frac{D_\etaJ(2\etaX)}{4\eta^2}=q(H)-q(X-H)-\eta^2\omega(HX^2H).",
        66: r"\inf_{B=B^*}\omega\big((jB-A)^2\big)=0.",
        70: r"F_R(p,q)=\fracR{2G}(1+pq).",
        72: r"1+i\left(\frac1s-\frac1c\right)\right]=\fracR{2G}(1+x^2-y^2).",
        78: r"\Phi(k,Y+Z,Y-Z)=\fracR{2G}\big(k+\detY-\detZ\big).",
        82: r"k+d_i(s)-d_i(c)",
        86: r"E_\sigma(t)=E_\sigma(r)\quad(\sigma\in\mathcalA),\qquadE_*(t)=E_*(r).",
        87: r"\delta=m_t-m_r=(\lambda-1)m_r+\frac{R_t}{2G}(\Xi_t-\Xi_r).",
        88: r"E_*(t)\leE_*(r)+D,\qquadE_*(r)\leE_*(t)+D.",
        90: r"M=\fraca{2G}(1+v^2),\qquadE_{\mathrm{round}}=2M.",
        91: r"\frac{ai}{Gs},\qquad\frac{E_t}{E_r}=\frac{a_t}{a_r}\frac{s_r}{s_t}"
        r"=\frac{a_t(1+v_t^2)}{a_r(1+v_r^2)}.",
        92: rf"\frac{{s_0}}{{i}}={s},\quad\frac{{s_\pi}}{{i}}={t},\quad"
        rf"E_\pi-E_0=\frac{{{gap.numerator}}}{{{gap.denominator}G}}.",
        94: r"v_t^2=\frac{2GF_r(a_t)}{a_t}-1,\qquadE_t=2F_r(a_t).",
        99: r"XR^2=a^3\sin^2\chi,\qquaddV(t+\pi)=dV(t).",
        101: r"\left[1+\epsilon^2(2\pm\sin^2\chi)^2\right].",
        102: rf"E_0=\frac{{1+{high}\epsilon^2}}{{G}},\qquad"
        r"E_\pi=\frac{1+\epsilon^2}{G},\qquad"
        rf"E_0-E_\pi=\frac{{{high - low}\epsilon^2}}{{G}}.",
        106: r"\rho\ge5/2,\qquad|j|\le1/10,\qquad-5/4\lep,q\le-3/4.",
        111: rf"\ge{(high - low) // 2}\epsilon^2/G.",
        115: r"E_\omega\ge2M\frac{\omega}{32}>E_0=2M.",
        119: r"\frac{M_T}{1+\lambda^2\|T\|^2}\leq_T(\lambda)\leM_T,",
        122: r"\widehatm_\lambda-b\|W\|^2q_W\lem_d\le\widehatm_\lambda+b\|T\|^2q_T.",
        123: r"S_\lambda=\fracI{1+\lambda^2m},\qquadO_\lambda=I-S_\lambda,",
        125: r"B^*(1+U^2-V^2)B",
        126: r"\frac{d_i(s)-d_i(c)}{\lambda^2}\right]"
        r"=\frac{\omega\big(B^*(\hatk+\mathcalQ(Y)-\mathcalQ(Z))B\big)}{2G}.",
        127: r"[\,\forallB,\p(jB)=q(jB)\,]\quad\Longrightarrow\quad[\,\forallX,\p(X)=q(X)\,].",
        128: r"p((X-jB)^2)<\delta\qquad\text{foreverystate}p.",
        130: r"p(X)^2\lep(X^2)\les^2.",
        131: r"\forallB,\\existsp:\quadp((X-jB)^2)\ger^2.",
        132: r"\existsp,q:\quadp(jB)=q(jB)\\(\forallB),\qquadp(X)-q(X)=2r.",
        133: r"\existsm,\\forallB:\quadm((X-jB)^2)\ger^2.",
        134: r"J(u)+t[J(X)+rD]",
        135: r"p(y)=2f(0,y),\quadq(y)=2f(y,0),\qquadp(X)-q(X)=2r.",
        136: r"I_{\mathrm{history}}\ge\frac{r^2}{2L^2},\qquadI_{\mathrm{slice}}=0.",
        137: r"p(X_{n+1,i})=F_{n,i}\big(p(X_{n,k_1}),\ldots,p(X_{n,k_m})\big).",
        138: r"\lim_{j\to\infty}p(X_{n_j,i_j})=p(X)",
        139: r"S_{x,t}+O_{x,t}=S_{y,u}+O_{y,u}=i>0.",
        140: r"v=\frac{da}{d\tau},\quadR=aR_0,\quadR\,\partial_\tau\log(a\ell_0)=R_0v.",
        141: r"\langlek-\detZ\rangle_0,\qquadB=\frac{R_0^3}{2G},\qquadm=a(A+v^2B).",
        142: r"F_a=\sqrta\,F,\quadF_a^*F_a=aL,\qquadY=(vL,0,0),\quad\mathcalQ(Y)=v^2L^2.",
        143: r"B=\frac{\omega((LF)^*(LF))}{2G}\ge0.",
        144: r"\mathrm{Var}_\sigma(A_\sigma+qB_\sigma),\qquadH(q)=\inf_\sigmaH_\sigma(q).",
        145: r"E_\sigma(\tau)=a(\tau)H_\sigma(v^2),\qquadE_*(\tau)=a(\tau)H(v^2).",
        146: r"H(p)\leH(q)+|p-q|D,\qquadH(q)\leH(p)+|p-q|D.",
        147: r"\frac{a_3}{q_2-q_1}\left[(q_2-q_3)\frac{m_1}{a_1}+(q_3-q_1)\frac{m_2}{a_2}\right].",
        148: r"H_\sigma(p),H_\sigma(q)<\infty\quad\Longleftrightarrow\quad"
        r"\mathrm{Var}\,A,\mathrm{Var}\,B<\infty.",
        149: r"E_\sigma(t),E_\sigma(u)<\infty\quad\Longrightarrow\quadv_t^2=v_u^2.",
        150: r"\theta\sin^2\theta\,d\theta=\frac\pi2,\qquad\frac12\int_{-1}^1|u|\,du=\frac12.",
        151: r"\mathbbE|f(P)-f(Q)|\le\frac{\pia}{4V}\int|\nablaf|\,dV.",
        152: r"\fracA{4\pia^2}\ge4z(1-z).",
        153: r"E_*=\frac{a(1+\dota^2)}{G}.",
        154: r"\mathbbE|\partial_tF_n(t)|=\frac{\pi}{2}\,\frac12\,\frac2\pi\,g_n.",
        155: r"1+\tfrac54\epsilon^2\leGE_*(0)\le1+9\epsilon^2,\qquadGE_*(\pi)=1+\epsilon^2.",
        156: r"|E_*(\pi)-\widehatE(\pi)|\}\ge\frac{\epsilon^2}{8G}.",
        157: r"\detT_\parallel=\epsilon^2p\,[p-3k(u^2+v^2)].",
        158: r"D_+=(3-x^2)(2x^2+3n^2),\qquadD_-=(1+x^2)(1+x^2+3u^2+3v^2).",
        159: r"D_+\ge4x^2+6n^2,\qquadD_-\ge1.",
        160: r"d=\tfrac{13}{5}\eta,\quadH=|LP|^2=1-dx^2,\quad\Psi(P)=\frac{LP}{\sqrtH}.",
        161: r"=\frac{\delta_{ij}}H-\frac{d\,a_ia_j}{H^2}.",
        162: r"J=\frac{\sqrt{1-d+dn^2}}{H^{3/2}},\qquadW=\frac{\sqrt{1-d}}{H^2}\ge1-d.",
        163: r"(1-z)^{-3/2}\le1+\frac{20}{13}z,\qquad\sqrt{1-d+dn^2}\le1-\fracd2(1-n^2).",
        164: r"\mathcalK_+\geJ+\tfrac{13}{10}\eta,\qquad\mathcalK_-\ge1+\eta.",
        165: r"b\ge1,\qquadb'\ge4z'(1-z')=1-(2z'-1)^2\ge1-d^2.",
        166: r"b'+\tfrac{13}{10}\etab\ge1+\tfrac54\eta,\quad\int\mathcalK_-\,d\mu\ge1+\eta.",
        167: r"s=\big(S_{(A+B)/2},S_{(A-B)/2},S_C\big),\qquad1+d_i(s)=1+AB-C^2.",
        168: r"(0)-E_*^{\mathrm{obs}}(\pi)\ge\frac{\epsilon^2}{4G}.",
        169: r"W=1+f\sin^2\chi>0,\qquadX=a/W^2,\qquadR=aW\sin\chi.",
        170: r"\rho\alpha=V-2\Sigma\sin^2\chi,\qquad\rho\beta=V+\Sigma\sin^2\chi.",
        171: r"F_k=1+P_k\big[P_k-3ks(1-z-n^2)\big].",
        172: r"m_k=\frac{\rho}{2G}\sqrtb\intF_k\,d\mu.",
        173: r"L_+=1+v^2-\tfrac23vs-\tfrac{16}{15}s^2,\qquadL_-=1+(v-s)^2.",
        174: r"E_{*,+}=\frac{\rho}{G}L_+,\qquadE_{*,-}=\frac{\rho}{G}L_-.",
        175: r"W_j=1-(P\cdotQ)^{2j}=1-\cos^{2j}\theta.",
        176: r"\mathbbE\!\left[W_j\left|\frac{\phi(P)-\phi(Q)}2\right|\right]\le\fracb2\,\mathbbEW_j.",
        177: r"\left|\int\phi\,z^j\,d\nu\right|\le\sqrt{b-1}\qquad(j=0,1,\ldots).",
        178: r"\mathbbE[\phi(P)\phi(Q)(P\cdotQ)^{2j}]\le(b-1)\mathbbEW_j\leb-1.",
        179: r"F_+=A+Cz-Dz^2+3sP_+n^2,\qquadL=L_+=A+C/3-D/5.",
        180: r"y(x)=x[1-(1-z)h],\qquada_1(z)=1-p+3(p+q)z-5qz^2.",
        181: r"B=1+2zh-z(1-z)h^2,\qquad\Psi(x,\mathbfw)=(y(x),\sqrtB\,\mathbfw).",
        182: r"J_2^2=a_1^2+Tn^2,\qquadJ_3=a_1\sqrtB.",
        183: r"F_+\ge1,\qquadF_+\geLJ_2,\qquadF_-\geL_-.",
        184: r"F_+^2-L^2J_2^2=L(2a_1g_1-LT)n^2+g_1^2n^4\ge0.",
        185: r"U=c_1z+c_2z^2+c_3z^3+c_4z^4-U^2/8,",
        186: r"M_{j,l+1}=\sum_{i=1}^4c_iM_{j+i,l}-M_{j,l+2}/8.",
        187: r"\delta=2w'-1=\int\phiJ_3\,d\nu,\qquadb'=\intJ_2\,d\mu.",
        188: r"|\delta|\le\tfrac12\sqrt{b-1},\qquadb'\ge1-\delta^2\ge1-(b-1)/4.",
        189: r"\sqrtb\intF_k\,d\mu\geL_k.",
        190: r"rb'-1\ge(r-1)\big[1-r(r+1)/4\big]\ge0.",
        191: r"E_{\sigma,k}\ge\frac{\rho}{G}L_k.",
        192: r"z=r^2y^2,\quadn^2=(1-r^2)y^2,\quad\langley^2\rangle=1/3,\quad\langley^4\rangle=1/5.",
        193: r"\overlineF_+(r)=1+v^2-s^2-\left(\tfrac23vs+\tfrac4{15}s^2\right)r^2+\tfrac15s^2r^4.",
        194: r"\overlineF_-(r)=1+(v-sr^2)^2.",
        195: r"\frac{d}{dr}\left(r^3\overlineF_k(r)\right)=r^2(3A_0-5D_0r^2+7C_0r^4)\ge0",
        196: r"GE_*(0)=1+\tfrac85\epsilon^2,\qquadGE_*(\pi)=1+\epsilon^2,\qquadE_*(0)-E_*(\pi)=\frac{3\epsilon^2}{5G}.",
        197: r"\min_{e\in\mathbbR}\max\{|E_*(0)-e|,|E_*(\pi)-e|\}=\frac{3\epsilon^2}{10G}.",
        198: r"x_r=\rho[r\alpha+(1-r)\beta]=V+\lambda\Sigma,\qquad\lambda=(1-3r)\sin^2\chi.",
        199: r"x_{1/3}=V,\qquadx_0=V+\Sigma.",
        200: r"v=|V|,\qquadp=|V+\Sigma|=v+ks.",
        201: r"v=\sqrt{i/S_1-1},\qquadp=\sqrt{i/S_2-1}.",
        202: r"D(v,p)=1+v^2-\tfrac23v(p-v)-\tfrac{16}{15}(p-v)^2.",
        203: r"E_*=\frac{\rho}{G}D(v,p)>0.",
        204: r"\frac{D-1}{v^2}=\begin{cases}z^2,&1/2\lez\le1,\\(9+22z-16z^2)/15,&1\lez\le3/2.\end{cases}",
        205: r"|D(v,p)-D(u,q)|\le\tfrac{41}{18}e.",
        206: r"D(v,p)-D(u,q)=\frac{9+11y}{15}(v^2-u^2)+\frac{11/y-16}{15}(p^2-q^2).",
        207: r"m^2=(1-t)v^2+tu^2=(1-t)p^2+tq^2.",
        208: r"e=12bd+9d^2,\qquadD(u,q)-D(v,p)=\tfrac{41}{18}e-\tfrac{169}{6}d^2.",
        209: r"|D(v,p)-D(u,q)|\le\frac{41}{18}\frac{1001}{1000}\,\delta.",
        210: r"\widehatE(t)=F\big(C,X(t,\cdot),R(t,\cdot),x_r(t)\big).",
        211: r"\mathcalR_\lambda(F)=\max_{j=0,1,2,3}\left|E_*(j\pi)-\widehatE(j\pi)\right|.",
        212: r"\begin{aligned}J(t)&=\tfrac12[\cost-\cos(t/2)+\sin(t/2)],\\M(t)&=\tfrac12[1+\cos(t/2)+\sin(t/2)].\end{aligned}",
        213: r"\begin{aligned}a(t)&=1+\epsilon\sin(2t)[1+\lambdaJ(t)/2],\\f(t)&=\epsilon\sint\,M(t).\end{aligned}",
        214: r"\begin{aligned}(|B|,|\dotB|,|\ddotB|)&\le(5/2,1,3/4),\\(|M|,|\dotM|,|\ddotM|)&\le(3/2,1/2,1/4).\end{aligned}",
        215: r"\begin{aligned}(|a-1|,|\dota|,|\ddota|)&\le(1/200,1/100,1/50),\\\max\{|f|,|\dotf|,|\ddotf|\}&\le1/200.\end{aligned}",
        216: r"h=\frac{GE_*-1}{\epsilon^2}.",
        217: r"\mathcalR_\lambda(F)\ge\frac{4329}{3200}\frac{\epsilon^2}{G}.",
        218: r"d_1=(2+\lambda)^2-\tfrac85,\qquadd_2=(2-\lambda)^2-1.",
        219: r"\min_{-2\le\lambda\le1}\\min_F\mathcalR_\lambda(F)=\frac{4329}{3200}\frac{\epsilon^2}{G}.",
        220: r"q=(\max\{x,0\})^{1/4},\quadf=-1-\tfrac87xq^3,\quadV(x)=3f^2-8xq^2.",
        221: r"V-\tfrac{13}7=\tfrac{192}{49}q^{14}+\tfrac87(q-1)^2\sum_{j=0}^5(j+1)q^j\\ge0.",
        222: r"3H^2=\rho,\quad2\dotH=-3H^2-p,\quad\doty=-3Hy-V'(\phi).",
        223: r"\phi=u^4,\quady=4u^3,\quadH=-1-\tfrac87u^7,\quada=\exp(-t-u^8/7).",
        224: r"S_s+O_s=0,\qquadS_c+O_c=1/2.",
        225: r"\dotX_{ni}-P_{ni}\in\overline{\left\{\sum_kc_kX_{n+1,j_k}:\c_k\in\mathbbR,\\sum_k|c_k|\lew_n\right\}}.",
        226: r"\sum_{n=0}^{\infty}\frac1{w_n}=\infty.",
        227: r"|d_{ki}(t)-d_{ki}(s)|\lew_k|t-s|M.",
        228: r"B_{n+m}(s),\quad|t-s|\le\sum_{k=n}^{n+m-1}\delta_k\quad\Longrightarrow\quadB_n(t).",
        229: r"B_{n2^m}(s),\quad|t-s|\lem/(8C)\quad\Longrightarrow\quadB_n(t).",
        230: r"2^{-k}|d_{ki}(u)|\le2^{-n-1}+\tfrac14\,2(2^{-n}+A)=2^{-n}+A/2.",
        231: r"\|T\dotX_{ki}\|\lew_kM,\quad|d_{ki}(t)-d_{ki}(s)|\le\|TX_{ki}(t)-TX_{ki}(s)\|.",
        232: r"x_n=\tfrac12w_n(t-T_{n+1}),\quadd_n=r(x_n),\quada_n=\tfrac12w_nr'(x_n).",
        233: r"\overline{j_s(\mathfrakB_s)}=\mathfrakA,\qquadp\circj_s=q\circj_s\\Longrightarrow\p=q.",
        234: r"I_s(p,q)=I_{\mathrm{h}}(p,q)=I_t(p,q).",
        235: r"\dotX=P+\sum_\alphai[H_\alpha,X],\qquad2\sum_\alpha\|H_\alpha\|\leC(n+1).",
        236: r"\frac{d}{dt}(z_1\cdotsz_m)=\sum_{j=1}^mz_1\cdotsz_{j-1}\dotz_jz_{j+1}\cdotsz_m.",
        237: r"\dotx=NF(x)+P,\quad\doty=NF(y)+P,\quad\|\dotx-\doty\|\leC\|x-y\|.",
        238: r"(f_s^{-1})_*(f_s)_*p=p,\qquad(f_s)_*p=(f_s)_*q\\Longrightarrow\p=q.",
        239: r"I_{\mathrm{h}}(p,q)\ge\tfrac12[p(B)-q(B)]^2>0.",
        240: r"K=\fracR{2N}\partial_th,\qquad\ell_d=\sqrt{h(d,d)},\qquadd^\topKd=\fracRN\,\partial_t\log\ell_d.",
        241: r"\theta=\tfrac13\operatorname{tr}K,\qquad\sigma=K-\theta\mathbf{1},\qquadd^\topKd=\theta+d^\top\sigmad.",
        242: r"d_{ij}^{\pm}=\sqrtp\,e_i\pm\sqrtq\,e_j,\qquadx_{ij}^{\pm}=pK_{ii}+qK_{jj}\pm2gK_{ij}.",
        243: r"Q(x)=\tfrac16\sum_{j=1}^6x_j^2=\frac{(\operatorname{tr}K)^2+2\|K\|_F^2}{15}=\theta^2+\tfrac2{15}\|\sigma\|_F^2.",
        244: r"K_{11}=\tfrac{3-5g}4a-\tfrac12b+\tfrac{3+5g}4c,\quadK_{12}=\tfrac{5g}4(x_{12}^+-x_{12}^-).",
        245: r"a\|K\|_F^2\leQ_D(K)\leb\|K\|_F^2.",
        246: r"3[Q_D(D)+Q_D(F)+Q_D(L)+Q_D(M)]+Q_D(E)=4.",
        247: r"\tfrac16\sum_jQ_{\mathrm{p}}((x_j-c_j)B)=D_cQ_{\mathrm{p}}(B),\qquadD_c=Q(x-c).",
        248: r"S_{s,c}=\frac{I_s}{1+D_c},\qquadO_{s,c}=\frac{D_cI_s}{1+D_c},\qquadS_{s,c}+O_{s,c}=I_s.",
        249: r"\frac{O_{s,0}}{S_{s,0}}=\theta^2+\tfrac2{15}\|\sigma\|_F^2,\qquadI_s>0.",
        250: r"D_c=i/S_{t,c}-1,\qquadx_j=\frac{1+6(D_0-D_{e_j})}{2}.",
        251: r"I_t^{-1}=3\left(\frac1{S_{t,e_1}}+\frac1{S_{t,-e_1}}-\frac2{S_{t,0}}\right).",
        252: r"1+Q(y-c)=2[1+Q(x-c)].",
        253: r"\|K-K'\|_F^2\le\tfrac{225}2\varepsilon^2.",
        254: r"\|K-K'\|_F^2=\tfrac54\sum_jv_j^2-\tfrac18s^2\le\tfrac{135}2\varepsilon^2+45a^2-\tfrac18(s-30a)^2.",
        255: r"K=\operatorname{diag}(v+s,v+s,v-2s),\quad\theta=v,\quadQ(x)=v^2+\tfrac45s^2.",
        256: r"d_\nu(K)=\detY=K(u,u)K(v,v)-K(u,v)^2=\nu^\top\operatorname{cof}(K)\nu.",
        257: r"d_\nu(K)=\theta^2-\theta\,\nu^\top\sigma\nu+\|\sigma\nu\|^2-\tfrac12\|\sigma\|_F^2.",
        258: r"d_\nu(K)=\nu_1^2r_2r_3+\nu_2^2r_3r_1+\nu_3^2r_1r_2.",
        259: r"m(S,t)=\fracR{2G}\left\langlek-\detZ+d_\nu(K)\right\rangle_A=\frac{R^3}{2G}\langle\mathcalK\rangle_A.",
        260: r"E_{\mathcalW}(t)=\inf_{w\in\mathcalW}\operatorname{Var}_Jm_w(\cdot,t)\\in[0,+\infty].",
        261: r"m_w^{\mathrm{gains}}(l,t)=m_w^{\mathrm{rods}}(l,t)=m_w^{\mathrm{cal}}(l,t).",
        262: r"E_{\mathcalW}=\inf_w\operatorname{Var}_J\left[\fracR{2G}\left\langlek-\detZ+\sum_{\mathrm{cyc}}\nu_i^2r_jr_k\right\rangle_A\right].",
        263: r"E_{\mathcalW}(t)\leE_{\mathcalW}(u)+\Delta,\qquadE_{\mathcalW}(u)\leE_{\mathcalW}(t)+\Delta.",
        264: r"m(X)=\omega(B^*X^2B)/b,\qquadq(Y)=\tfrac16\sum_{i=1}^6m(Y_i).",
        265: r"S=\fracI{1+q(Y)},\quadO=\frac{Iq(Y)}{1+q(Y)},\quadS+O=I.",
        266: r"q(Y)=m(\theta)+\tfrac2{15}\left(\sum_im(\sigma_{ii})+2\sum_{i<j}m(\sigma_{ij})\right).",
        267: r"d=m((X+Y)/2)-m((X-Y)/2)-m(P).",
        268: r"K_1=\operatorname{diag}(A,A,C),\quadK_2=\operatorname{diag}(A,C,A),\qquad(d_1,d_2)=(1,0).",
        269: r"-\tfrac{15}4q\led\le\tfrac94q,\qquad|d+\tfrac34q|\le3q.",
        270: r"15q=\tfrac53m(X+Y)+3m(Z+(X+Y)/3)+m(X-Y)+4[m(P)+m(Q)+m(T)].",
        271: r"u^2=\frac{45q+12d}{32},\qquadv^2=\frac{45q-20d}{32}.",
        272: r"K=\operatorname{diag}((u+v)A,(u-v)A,-2uA/3).",
        273: r"15q=\tfrac{20}3u^2+4v^2,\qquadd=u^2-v^2.",
        274: r"A_0=(X+Y)/2,\qquadA_1=(X-Y)/2,\qquadA_2=P.",
        275: r"d=(i/s_0-1)-(i/s_1-1)-(i/s_2-1).",
        276: r"J(a,b)=(a_0+a_1,a_0-a_1,b_0-2a_0/3,a_2,b_1,b_2).",
        277: r"15q=\tfrac{20}3a_0^2+4(a_1^2+a_2^2)+W(b),\quadd=a_0^2-a_1^2-a_2^2.",
        278: r"\gamma=-\frac{20a_0^2/3-4(a_1^2+a_2^2)}{W(b)},\quadK_\pm=J(w\pma,(\gamma\pm1)b).",
        279: r"F=\frac{\omega(B^*kB)}b+d-m(Z_0)+m(Z_1)+m(Z_2),\qquadm_{\mathrm{f}}=\fracb{2G}F.",
        280: r"m_{\mathrm{f}}(t)-\frac{b_t}{b_u}m_{\mathrm{f}}(u)=\frac{b_t}{2G}(F_t-F_u).",
        281: r"\alpha=\sin\chi\cos\chi\,(d\phi-d\psi),\qquad\beta=\cos^2\chi\,d\phi+\sin^2\chi\,d\psi.",
        282: r"ds_4^2=-N^2ds^2+a^2(d\chi^2+\alpha^2)+b^2\beta^2,\qquadD=N^{-1}\partial_s.",
        283: r"x=1/a,\quady=b/a^2,\qquadU=Da/a,\quadV=Db/b.",
        284: r"A=4\pi^2ab\sin\chi\cos\chi,\quadR=R_0\sqrt{\sin(2\chi)},\quadR_0=\sqrt{\piab/2}.",
        285: r"Y=R\begin{pmatrix}U&0\\0&V\end{pmatrix},\qquadZ=R\begin{pmatrix}2x\cot(2\chi)&-y\\-y&0\end{pmatrix}.",
        286: r"m(u)=\frac{R_0^3}{2G}\Psi\,(\sinu)^{3/2},\qquadE_{\mathrm{H}}=\frac{R_0^3}{G}|\Psi|.",
        287: r"E_{\mathrm{S}}=\fracaG(1+a^2U^2),\qquadE_{\mathrm{H}}=(\pi/2)^{3/2}E_{\mathrm{S}}>E_{\mathrm{S}}>0.",
        288: r"\lambda_1=\cos\eta\,d\chi+\sin\eta\,\alpha,\quad\lambda_2=-\sin\eta\,d\chi+\cos\eta\,\alpha,\quad\lambda_3=\beta.",
        289: r"[X,Y]=2yZ,\qquad[Y,Z]=hX,\qquad[Z,X]=hY.",
        290: r"\mathrm{Ric}_{TT}=-2(DU+U^2)-(DV+V^2),",
        291: r"\mathrm{Ric}_{XX}=\mathrm{Ric}_{YY}=DU+HU+4x^2-2y^2,\quad\mathrm{Ric}_{ZZ}=DV+HV+2y^2.",
        292: r"C=4x^2-y^2+U^2+2UV-\Lambda=0,",
        293: r"DU=\Lambda-4x^2+2y^2-HU,\qquadDV=\Lambda-2y^2-HV.",
        294: r"w_n=(|\Lambda|+9M^2)(n+1).",
        295: r"D\Psi=U(\Lambda-3\Psi)+3(V-U)y^2,\qquadDJ=3a^3y^2(V-U).",
        296: r"J(t)=J(s)+\int_s^t3Na^3y^2(V-U)\,dz.",
        297: r"E_{\mathrm{H}}(t)=\frac{R_0(t)^3}G\left|\frac{\Lambda}3+\frac{J(t)}{a(t)^3}\right|.",
        298: r"2\Psi=\Lambda-4x^2+3y^2-\frac{i/s_h-1}{a^2}.",
        299: r"g=1+s^2,\quadf=(1+2\mus-s^2)/g,\quadN=\fracL{2\sqrtf},\quada=L\sqrtg,\quadb=2L\sqrtf.",
        300: r"U=\frac{2s\sqrtf}{Lg},\quadV=\frac{f'}{L\sqrtf},\quadgf'=2\mu-2s-2sf.",
        301: r"sgf'=(1-s^2)f-g,\qquadgf''=-2-2f-4sf'.",
        302: r"s=r,\qquadL=g(r)^{-1/2},\qquad\mu=\frac{g(r)^2/4-1+r^2}{2r}.",
        303: r"V=-\frac{3+r^2}{2r},\qquad\vartheta=\frac{2U+V}{3}=\frac{r-1/r}{2},\qquadz=\frac{U-V}3=\frac{r+1/r}{2}.",
        304: r"Q_R=R^2(\vartheta^2+\tfrac45z^2).",
        305: r"E(r)=\frac{(\pi/2)^{3/2}}{2G}(1+r^2),\qquadE(r)=r^2E(-1/r).",
        306: r"E>BF\qquad\lor\qquadF>BE.",
        307: r"\Psi=\frac{4(1-s)(1+4s+s^2)}{(1+s^2)^3},\qquadg(\mathcalR(T,X)Y,Z)=(V-U)y.",
        308: r"\mathcalF=E\theta^{03}+B\theta^{12},\qquad{*}\mathcalF=B\theta^{03}-E\theta^{12}.",
        309: r"DE=2yB-2UE,\qquadDB=-2yE-2UB.",
        310: r"L/2-\Lambda+W,\quadL/2+\Lambda+W,\quadL/2+\Lambda+W,\quadL/2+\Lambda-W.",
        311: r"L=4x^2-y^2+U^2+2UV-\Lambda-W,",
        312: r"\begin{aligned}DU&=\Lambda-4x^2+2y^2-HU+L/2+W,\\DV&=\Lambda-2y^2-HV+L/2-W.\end{aligned}",
        313: r"DW=-4UW,\qquadDL=-(2U+V)L.",
        314: r"D(a^4W)=0,\qquadD(a^2bL)=0.",
        315: r"D(C-W)=-HL-2H(C-L-W).",
        316: r"z=(x,y,U,V,E,B),\qquad\partial_sz=N(s)F_\Lambda(z).",
        317: r"\mathcalS=(V-U)(3y^2-L/2)-UW,\qquadD\Psi=U(\Lambda-3\Psi)+\mathcalS.",
        318: r"J(t)=J(s)+\int_s^tNa^3\mathcalS\,dz.",
        319: r"E_{\mathrm{H}}=\frac{R_0^3}{2G}\left|\Lambda+L+W-4x^2+3y^2-\frac{i/s_h-1}{a^2}\right|,",
        320: r"E_{\mathrm{H}}(t)=\frac{R_0(t)^3}G\left|\frac{\Lambda}3+\frac{J(s)+\int_s^tNa^3\mathcalS\,dz}{a(t)^3}\right|.",
        321: r"0<E_{\mathrm{H}}(t)=E_{\mathrm{H}}(s)=\frac1G\left(\frac{\piab}2\right)^{3/2}\frac{b^2}{a^4}<\infty.",
        322: r"S_{t,c}+O_{t,c}=i>0\qquad(\forallt,c).",
        323: r"L=2y^2>0,\qquadW=2(x^2-y^2),\qquad\Lambda=2x^2-y^2,\quadb\lea.",
        324: r"0=L/2-\Lambda+W,\quad4x^2-2y^2=L/2+\Lambda+W,\quad2y^2=L/2+\Lambda-W.",
        325: r"A=2\sqrt{x^2-y^2},\qquadE=A\sin(2yt+c),\qquadB=A\cos(2yt+c).",
        326: r"i=1/2,\qquadS_{t,0}=1/2,\qquadO_{t,0}=0.",
        327: r"L=\tfrac18,\quadW=\tfrac38,\quad\Lambda=\tfrac7{16},\quadA=\tfrac{\sqrt3}2,\quad2y=\tfrac12.",
        328: r"R_0=\sqrt\pi,\quadE_{\mathrm{H}}=\frac{\pi^{3/2}}{16G},\qquad\dotE(0)=\sqrt3/4\quad(c=0).",
        329: r"1-q_P^2=\frac1{16\sqrt2},\qquad1-q_L^2=\frac1{16(1+\log2)}.",
        330: r"S_{t,c}=i/(1+Q(c)),\quadS_{t,c}+O_{t,c}=i,\quadO_{t,0}=0.",
        331: r"E_P=\fraca{16G},\qquadE_L=+\infty.",
        332: r"C_0=R_0^3/G,\qquadF=C_0\Psi,\qquadE_{\mathrm{H}}=|F|,\qquadDC_0=\tfrac32(U+V)C_0.",
        333: r"DF=C_0\mathcalP,\qquad\mathcalP=U(\Lambda-W)+(V-U)(\tfrac32\Psi+3y^2-L/2).",
        334: r"(\foralls,t\inJ_0,\E_{\mathrm{H}}(s)=E_{\mathrm{H}}(t))\quad\Longleftrightarrow\quad(\forallt\inJ_0,\\mathcalP(t)=0).",
        335: r"\delta=V-U,\qquadZ_*=\Psi+2y^2,\qquad\mathcalP=\tfrac32\deltaZ_*.",
        336: r"g_*=\Psi\deltaZ_*,\qquad\frac{d}{dt}E_{\mathrm{H}}^2=3NC_0^2g_*.",
        337: r"\begin{aligned}D\delta&=4(x^2-y^2)-(2U+V)\delta,\\DZ_*&=-3UZ_*+(7V-5U)y^2.\end{aligned}",
        338: r"|u-t|<\epsilon,\qquadE_{\mathrm{H}}(u)\neE_{\mathrm{H}}(t).",
        339: r"\tau(s)=\int_{s_*}^sN(v)\,dv,\qquad\frac{ds}{d\tau}=\frac1{N(s)}.",
        340: r"S_{\tau,c}+O_{\tau,c}=\tfrac12,\qquadE_r(0)=r^2E_{-1/r}(0)>0.",
        341: r"Q(t)=i/S_{t,0}-1=T^2+\tfrac45w,\quadT=(2U+V)/3,\quadz=(U-V)/3,\quadw=z^2.",
        342: r"\begin{aligned}\dotT&=-T^2-2w,&\dotz&=\tfrac43(Y-X)-3Tz,\\\dotX&=-2(T+z)X,&\dotY&=-2(T+4z)Y.\end{aligned}",
        343: r"\begin{aligned}\dotw&=\tfrac83m-6Tw,&\dotm&=\tfrac43A^2-5Tm-2wB,\\\dotA&=-2TA-2zB,&\dotB&=-2TB-2z(16Y-X).\end{aligned}",
        344: r"m=0,\quad\dotm=-6wX,\qquad\ddotm=78TwX+60wzX.",
        345: r"\begin{aligned}0&\leu,\qquad9u<5q,\qquadf=-T(11q-9u),\\2g&=15q^2+186qu-189u^2.\end{aligned}",
        346: r"c=31q/63,\qquadu_\pm=c\pm\sqrt{c^2+(15q^2-2g)/189}.",
        347: r"u+v=\frac{62}{63}q,\qquad81uv=[11q-9(u+v)]^2=(15q/7)^2.",
        348: r"X=\frac{5q-9u}{4},\quada=b=\frac1{\sqrtX},\quadT=-\frac{f}{11q-9u},\quadw=u+X.",
        349: r"\begin{aligned}T_1&=-T^2-2w,\qquadw_1=-6Tw,\\T_2&=-2TT_1-2w_1,\\w_2&=-16wX-6(T_1w+Tw_1),\\T_3&=-2(T_1^2+TT_2)-2w_2,\\w_3&=208TwX-6(T_2w+2T_1w_1+Tw_2)+160Xwz.\end{aligned}",
        350: r"\begin{aligned}B_3&=6T_1T_2+2TT_3+\tfrac45w_3^+,\\Q^{(3)}&=B_3+128Xwz.\end{aligned}",
        351: r"\begin{aligned}z&=\frac{Q^{(3)}-B_3}{128Xw},\quadU=T+z,\quadV=T-2z,\\E_{\mathrm{H}}&=\frac{(\pia^2/2)^{3/2}}{G}|X+UV|.\end{aligned}",
        352: r"Q_1^{(j)}(0)=Q_2^{(j)}(0)\quad(0\lej\le2),\qquadE_1(0)>CE_2(0)>0.",
        353: r"Q_1^{(3)}(0)-Q_2^{(3)}(0)=256z^3\ne0.",
        354: r"\begin{aligned}(q,f,g)&=(29/16,-357/32,11463/128),\\(Q_1^{(3)},Q_2^{(3)})&=(-94879/128,-158879/128).\end{aligned}",
        355: r"\begin{aligned}Q(H)&=\frac{(\operatorname{tr}H)^2+2\operatorname{tr}(H^2)}{15},\\S(H)&=\frac{i}{1+Q(H)},\qquadO(H)=\frac{iQ(H)}{1+Q(H)}.\end{aligned}",
        356: r"\begin{aligned}\theta&=(1+D_0-D_1)/2,\qquadV=\tfrac{15}{2}(D_0-\theta^2),\\\det\sigma&=(15D_s-2V-2V^2)/12.\end{aligned}",
        357: r"\begin{aligned}\operatorname{tr}\sigma^3&=3\det\sigma,\quad\operatorname{tr}\sigma^4=V^2/2,\\15Q(\sigma+\lambda\sigma^2)&=2V+12\lambda\det\sigma+2\lambda^2V^2.\end{aligned}",
        358: r"\det(zI_3-K)=w^3-\tfrac12Vw-\det\sigma.",
        359: r"K_1=\operatorname{diag}(s,s,0),\qquadK_2=\operatorname{diag}(0,s,s).",
        360: r"\begin{aligned}ds^2&=-dt^2+a^2d\xi^2+b^2d\eta^2+c^2d\zeta^2,\qquadt>0,\\(a,b,c)&=(t^p,t^q,t^r),\qquad(p,q,r)=\frac{(u+1,-u,u(u+1))}{N}.\end{aligned}",
        361: r"\begin{aligned}p+q+r&=p^2+q^2+r^2=1,\\(H_1,H_2,H_3)&=(p,q,r)/t,\qquadabc=t.\end{aligned}",
        362: r"\begin{aligned}\mathrm{Ric}_{00}&=-\sum_j(\dotH_j+H_j^2)=0,\quad\mathrm{Ric}_{jj}=\dotH_j+H_j\sum_kH_k=0,\\\langleR(X_1,X_2)X_2,X_1\rangle&=pq/t^2<0.\end{aligned}",
        363: r"\begin{aligned}q&=tH_2,\qquadd_q=\sqrt{(1-q)(1+3q)},\\p&=(1-q-d_q)/2,\qquadr=(1-q+d_q)/2,\qquadu=r/p.\end{aligned}",
        364: r"\begin{aligned}(j_t)_*\mu=(j_t)_*\nu&\\Longrightarrow\\mu=\nu,\\\mu\ne\nu&\\Longrightarrow\S_t(H)+O_t(H)=i>0.\end{aligned}",
        365: r"\theta=x/3,\quadV=2x^2/3,\quadQ(K)=x^2/5,\quadS=\frac{i}{1+x^2/5}.",
        366: r"\begin{aligned}Q(K+\lambdaK^2)&=b_\lambda+c_\lambda\Pi,\\b_\lambda&=\frac{x^2(1+\lambdax)^2}{5},\qquadc_\lambda=\frac{4\lambdax^3(3+2\lambdax)}{15}.\end{aligned}",
        367: r"\begin{aligned}\Pi&=(i/S_\lambda-1-b_\lambda)/c_\lambda=q^3-q^2,\\f&=-q=\frac{u}{u^2+u+1}\in(0,\tfrac13),\qquad-\Pi=f^2(1+f),\\\frac{i}{1+b_\lambda}&<S_\lambda<\frac{i}{1+b_\lambda-\tfrac4{27}c_\lambda}.\end{aligned}",
        368: r"\begin{aligned}h(v)&=(1-\cosv)/2,\qquad\zeta=v+h(v)\sin\xi,\\\partial_\xi\zeta&=h(v)\cos\xi,\quad\partial_v\zeta=1+\tfrac12\sinv\sin\xi\ge\tfrac12.\end{aligned}",
        369: r"\begin{aligned}Y&=(c/a)^2,\qquady=Yh(v)^2,\quads=(c/a)h(v)\cos\xi,\\W(y,\xi)&=\sqrt{1+y\cos^2\xi}=\sqrt{1+s^2},\qquaddA=abW\,d\xi\,d\eta.\end{aligned}",
        370: r"\begin{aligned}F(y)&=\langleW\rangle,\quadJ(y)=\langle\cos^2\xi/W\rangle,\\|\Sigma_v|&=4\pi^2abF(y),\qquadR=\sqrt{\piabF(y)}.\end{aligned}",
        371: r"\mathcalK=\frac{H_2(H_1+s^2H_3)}{1+s^2}=\frac{q}{t^2}\frac{p+rs^2}{1+s^2}.",
        372: r"\begin{aligned}U&=R\operatorname{diag}\left(\frac{H_1+s^2H_3}{1+s^2},H_2\right),\qquadZ=R\operatorname{diag}(d,0),\\\mathcalL(0,U+Z,U-Z)&=\fracR{2G}(\detU-\detZ)=\frac{R^3}{2G}\mathcalK.\end{aligned}",
        373: r"\begin{aligned}C&=\frac{(\piab)^{3/2}}{2Gt^2},\qquady=Yh(v)^2,\\m(v,t)&=Cq\sqrt{F(y)}\left[pF(y)+(r-p)yJ(y)\right].\end{aligned}",
        374: r"\begin{aligned}A(y)&=F(y)^{3/2}-1,\qquadB(y)=\sqrt{F(y)}\,yJ(y),\\\Delta(y)&=pA(y)+(r-p)B(y).\end{aligned}",
        375: r"\begin{aligned}E_u(t)&=\operatorname{Var}_{[0,2\pi]}m(\cdot,t)=2C(-q)\Delta(Y)\\&=\frac{(\piab)^{3/2}}G(-H_2)\left[H_1A(Y)+(H_3-H_1)B(Y)\right].\end{aligned}",
        376: r"\begin{aligned}m_{\parallel}(v,t)&=m(0,t)=Cqp<0,\\\operatorname{Var}_{[0,2\pi]}m_{\parallel}(\cdot,t)&=0<E_u(t).\end{aligned}",
        377: r"\begin{aligned}2\ellW_y&\le(\ell^2+1)W_z+(y-z)\frac{\cos^2\xi}{W_z},\\F(y)^2&\leF(z)^2+(y-z)F(z)J(z).\end{aligned}",
        378: r"\begin{aligned}(a_0-b_0)^2(3a_0^2+2a_0b_0+b_0^2)&=3a_0^4-4b_0a_0^3+b_0^4,\\4b_0[A(y)-A(z)]&\le3[F(y)^2-F(z)^2].\end{aligned}",
        379: r"\begin{aligned}A(y)-A(z)&\le(y-z)l(z),\\\frac{A(z)}z&\le\frac{A(y)}y,\qquad\frac{B(z)}z\le\frac{B(y)}y,\qquad\frac{\Delta(z)}z\le\frac{\Delta(y)}y.\end{aligned}",
        380: r"\begin{aligned}\delta&=2(r-p),\qquadd=(1+3r)/2,\qquad\beta=(1+3p)/2,\\\gamma&=d-\delta=(1-r+4p)/2,\qquadC_*=\pi^{3/2}(-q)/G.\end{aligned}",
        381: r"\left(\frac{s}{t}\right)^d\le\frac{E_u(t)}{E_u(s)}\le\left(\frac{s}{t}\right)^\gamma.",
        382: r"\begin{aligned}t^dE_u(t)&=C_*\Delta(t^\delta),\\t^\gammaE_u(t)&=C_*\frac{\Delta(t^\delta)}{t^\delta}.\end{aligned}",
        383: r"\begin{aligned}\lim_{t\downarrow0}t^\gammaE_u(t)&=C_*(4r-p)/8,\\\lim_{t\to\infty}t^\betaE_u(t)&=2^{3/2}(-q)r/G.\end{aligned}",
        384: r"\begin{aligned}1\leF(y)&\le1+y,\qquad\frac{1}{2(1+y)}\leJ(y)\le\tfrac12,\\l(y)\leA(y)/y&\lel(0)=\tfrac38,\qquadB(y)/y=\sqrt{F(y)}J(y).\end{aligned}",
        385: r"\begin{aligned}\frac{F(z^2)}z,\\frac{z^2J(z^2)}z&\longrightarrow\langle|\cos\xi|\rangle=2/\pi,\\\frac{A(z^2)}{z^{3/2}},\\frac{B(z^2)}{z^{3/2}}&\longrightarrow(2/\pi)^{3/2}.\end{aligned}",
        386: r"d=25/14,\qquad\gamma=13/14,\qquad\beta=8/7,\qquad\frac{4r-p}{8}=\frac38.",
        387: r"\begin{aligned}E_u(1)&=H\frac{u(u+1)}{N^2}\left[A_1+(u-1)B_1\right],\\E_2(1)&=6C_0/49.\end{aligned}",
        388: r"0<uE_u(1)<C_0,\qquad\frac{E_2(1)}{E_u(1)}>\frac{6u}{49}.",
        389: r"E_2(1)\leMa,\qquada\leME_u(1),\qquadE_2(1)\leM^2E_u(1).",
        390: r"0<D=\frac{u^2(u+1)^2}{N^3}<u^{-2},\qquad0\lec_\lambda\le\tfrac83(1+b_\lambda).",
        391: r"0\leS_\lambda-S_*=O_*-O_\lambda=\frac{ic_\lambdaD}{(1+Q_\lambda)(1+b_\lambda)}\le\frac{8i}{3u^2}.",
        392: r"\begin{aligned}f&=-q\in(0,1/3),\quadD=f^2(1+f),\\X&=f(1+f),\quadZ=f(r-p),\\X^2&=D(1+f),\qquadZ^2=D(1-3f),\\E_u(1)&=H[A_1(X-Z)/2+B_1Z].\end{aligned}",
        393: r"\begin{aligned}\delta_D&=(f-g)[f^2+(f+g)(1+g)],\\0&\le3D'(f-g)\le\delta_D.\end{aligned}",
        394: r"\begin{aligned}|X-X'|&\le2\sqrt{\delta_D},\qquad|Z-Z'|\le\sqrt{\delta_D},\\|E_u(1)-E_v(1)|&\le2C_0\sqrt{|D-D'|}.\end{aligned}",
        395: r"|\widehatE-E_u(1)|\le2C_0\sqrt{5\varepsilon/i}\qquad(u>1).",
        396: r"\begin{aligned}S_u&=i/b_u,\quadb_u=9/5-4D/3,\quad1\leb_u\le9/5,\\i|D-D'|&=\tfrac34b_ub_v|S_u-S_v|\le\tfrac{243}{100}|S_u-S_v|.\end{aligned}",
        397: r"i|D-D'|\le\tfrac{243}{50}\varepsilon\le5\varepsilon.",
        398: r"|\widehatE-E_u(1)|>\frac{HB_1}{72}\sqrt{\frac{\varepsilon}{3i}}.",
        399: r"\frac{HB_1}{18}\leuE_u(1)<C_0.",
        400: r"E_u(1)-E_v(1)>\frac{E_u(1)}2\ge\frac{HB_1}{36}\sqrt{\frac{\varepsilon}{3i}}.",
        401: r"i=S_r+O_r>0,\qquadd_t=\frac{i}{S_t}-1.",
        402: r"H=\frac{1}{2N}\partial_th,\qquadd_j^\topHd_j=\frac{1}{N}\partial_t\log\ell_{d_j},\quad\ell_d^2=h(d,d).",
        403: r"\begin{aligned}B&=C+\operatorname{cof}H,\qquadn=x\timesy,\\n^\topBn&=n^\topCn+H(x,x)H(y,y)-H(x,y)^2.\end{aligned}",
        404: r"x_j=3d_j^\top(\operatorname{cof}H)d_j,\qquadD_c=\tfrac16\sum_j(x_j-c_j)^2.",
        405: r"S=\frac{I}{1+D_c},\qquadO=\frac{D_cI}{1+D_c},\qquadS+O=I.",
        406: r"\operatorname{cof}(H+aI_3)=\operatorname{cof}H+a\big((\operatorname{tr}H)I_3-H\big)+a^2I_3.",
        407: r"\begin{aligned}D&=\operatorname{cof}(H+I_3)-\operatorname{cof}H-I_3,\\H&=\tfrac12(\operatorname{tr}D)I_3-D.\end{aligned}",
        408: r"\begin{aligned}\dotx&=F(t,x)+p(t),\quadx(t)\inD_t,\qquad\ell_n=2^{-n},\\\|a-b\|&<\ell_n\\Longrightarrow\\|F(t,a)-F(t,b)\|\lew_n\ell_n,\quada,b\inD_t.\end{aligned}",
        409: r"\Delta_n=\frac{1}{4w_n},\qquad\sum_{n\ge0}\Delta_n=\infty.",
        410: r"\ell_{n+1}-\ell_{n+2}\le|t-s|\,w_n\ell_n\quad\Longrightarrow\quad|t-s|\ge\Delta_n.",
        411: r"\|z(s)\|\le\ell_{n+m+1},\quad|t-s|\le\sum_{k=n}^{n+m-1}\Delta_k\quad\Longrightarrow\quad\|z(t)\|\le\ell_{n+1}.",
        412: r"v_n=\min\{w_n/2,(3/2)^n\},\qquadT_n=2\sum_{j\gen}1/v_j.",
        413: r"x(t)=\sum_n\ell_nP_n(t),\qquadF(t,y)=\sum_n\ell_nP'_n(t)[y/\ell_{n+1}]_0^1.",
        414: r"u_i(x_s)\inU_s=\overline{\operatorname{ran}j_s},\qquad\overline{\operatorname{alg}^*_{\mathbbR}}\{u_i(x_t):i,t\}=\mathcalA.",
        415: r"\left\|\frac{d}{dt}(x_t+W)\right\|\lew_n\ell_n.",
        416: r"\begin{aligned}L_n(x)&=x(-\log|x|)^n\quad(x\ne0),\qquadL_n(0)=0,\\f(x)&=-6-\tfrac18x(2L_2(x)+2L_1(x)+x),\\V(x)&=3f(x)^2-\tfrac12L_2(x)^2.\end{aligned}",
        417: r"|P|=\left|y^2/2-V(x)\right|\ley^2/2+V(x)=\rho.",
        418: r"\begin{aligned}\phi_b(t)&=\begin{cases}0&t\leb,\\\exp[-1/(t-b)]&t>b,\end{cases}\\h_b&=f(\phi_b),\qquada_b(t)=\exp\!\left(\int_0^th_b(s)\,ds\right).\end{aligned}",
        419: r"\begin{aligned}3h^2&=y^2/2+V(\phi),\quad\doth=-y^2/2,\\\dota&=ha,\qquad\doty=-3hy-V'(\phi).\end{aligned}",
        420: r"\mathcalR_b(b)=\mathcalR_c(b),\quadh_b(c)<h_c(c)=-6,\quad3h_b(c)^2>108.",
        421: r"(S+O)_b=0,\qquad(S+O)_c=\tfrac12.",
        422: r"\pi_j\sigma(Y)=Y\pi_j,\quadK_j=\pi_jV,\qquad\Phi(Y)=V^*\sigma(Y)V.",
        423: r"\|K_iu\|^2,\qquad\tfrac12\|K_iu+\xiK_ju\|^2,\quad\xi\in\{1,\mathrmi\}.",
        424: r"\langleK_iu,K_ju\rangle=c_{ij}\quad(\|u\|=1)\quad\Longleftrightarrow\quadK_i^*K_j=c_{ij}1.",
        425: r"\langleM_Xw,M_Yv\rangle=\langleM_1w,M_{X^*Y}v\rangle.",
        426: r"\|M_Xw\|^2+\|M_Dw\|^2=\|X\|^2\|M_1w\|^2.",
        427: r"YK_i=K_iX,\quad\sigma(Y)V=VX,\quad\Phi(Y)=X,\quad\Phi(Y^2)=X^2.",
        428: r"\Phi(T^*T)-\Phi(T)^*\Phi(T)=R^*R.",
        429: r"2\langlex,y\rangle=\langle(1-T)x,y\rangle+\langlex,(1+T)y\rangle.",
        430: r"I_{\mathrm{out}}(u,v)\le\tfrac12\left(1-|\langleK_iu,K_jv\rangle|^2\right).",
        431: r"\langleK_iw,K_jw\rangle=\|w\|^2\langleK_iu,K_ju\rangle.",
        432: r"P=vv^*/c,\quadQ=1-P,\quad(QK_j)^*QK_k=(c_{jk}-c_{ji}c_{ik}/c)1.",
        433: r"Y=vXv^*/c+QZQ,\qquadYK_j=K_jX.",
        434: r"p'(Y)=\frac{3p(Y)+p(XYX)}4,\qquadp(Y)=\frac{3p'(Y)-p'(XYX)}2.",
        435: r"2L'(Y)-Q'(Y)=\tfrac14\big(2L(2Y)-Q(2Y)\big).",
        436: r"\tfrac12\|K_0u+K_1u\|^2=\tfrac12+\tfrac{\sqrt3}{4}\langleu,Xu\rangle.",
        437: r"c_j(a)=-3d_j^\topCd_j-a,\qquadx_j-c_j(a)=3d_j^\topBd_j+a.",
        438: r"d_a=\frac{i}{S_a}-1=(m+a)^2+v,\qquadv=\tfrac65\|\operatorname{dev}B\|_F^2.",
        439: r"\begin{aligned}L(x+y)+L(x-y)&=2L(x)+2L(y),\\L(x+y)&=L(x-y)\quad(x_jy_j=0\\forallj),\\L(ue_i)&=L(ue_j),\qquadL(u\mathbf1)=u^2.\end{aligned}",
        440: r"L(z)=\sum_jL(z_je_j)=\tfrac16\sum_jz_j^2.",
        441: r"L((\kappa+8\piGe)\mathbf1)=\max_{a=\pm\kappa}L(x-c(a)),\quade\ge0.",
        442: r"\begin{aligned}8\piGe_\kappa(B)&=\sqrt{(\kappa+|m|)^2+v}-\kappa\\&=\sqrt{\max\{i/S_\kappa-1,i/S_{-\kappa}-1\}}-\kappa.\end{aligned}",
        443: r"(R_\kappa-|m|)(R_\kappa+|m|+2\kappa)=v.",
        444: r"R_{b\kappa}(bm,b^2v)=bR_\kappa(m,v),\qquadE_{\kappa/L^2}[L^3V,B/L^2]=LE_\kappa[V,B].",
        445: r"\nu(u^{-1}A)=\mu(A)\quad(A\in\mathcalB_X).",
        446: r"\begin{aligned}D(c1_A)&=c\nu(A),\quadD(f+g)=D(f)+D(g)\quad(fg=0),\\D(\sup_nf_n)&=\sup_nD(f_n)\qquad(f_n\uparrow).\end{aligned}",
        447: r"D(g\circu)=\int_Xg\,d\mu.",
        448: r"z=F_x(v)=v+\tfrac12(1-\cosv)\sinx,\qquadJ=1+\tfrac12\sinv\sinx.",
        449: r"\int_0^{2\pi}g(x,y,F_x(v))J\,dv=\int_0^{2\pi}g(x,y,z)\,dz.",
        450: r"E_\kappa(t)=\int_{X}e_\kappa(B_t)\,d\mu_t=\int_X\frac{\sqrt{\max_{a=\pm\kappa}(i/S_{t,a}-1)}-\kappa}{8\piG}\,d\mu_t.",
        451: r"H_s=H_t=0,\qquadC_s=C_t,\quad\mu_s=\mu_t.",
        452: r"1+\widehatd_{t,a}=(i_r/i_t)(1+d_{t,a}).",
        453: r"\kappa+8\piG\widehate=\sqrt{r^2(1+z^2)-1}.",
        454: r"\widehate-e_\kappa\\ge\\delta=\frac{r-1/r}{8\piG}>0.",
        455: r"r^2(1+z^2)-1-(z+r-1/r)^2=(r^2-1)(z-1/r)^2.",
        456: r"\widehatE\geE_\kappa+\delta\,\mu(X).",
        457: r"V=V_0a_1a_2a_3,\quadh_i=\frac{\dota_i}{Na_i},\quadb_i=C_{ii}+h_jh_k,\quad(i,j,k)=(1,2,3),\dots.",
        458: r"\begin{aligned}m&=b_1+b_2+b_3,\\v&=\tfrac25\sum_{i<j}(b_i-b_j)^2+\tfrac{12}5\sum_{i<j}C_{ij}^2,\\E_\kappa&=\frac{V_0a_1a_2a_3}{8\piG}\left(\sqrt{(\kappa+|m|)^2+v}-\kappa\right).\end{aligned}",
        459: r"\begin{aligned}8\piG\DeltaE&=(W-V)R+W(R'-R),\\R'-R&=\frac{(|n|-|m|)(2\kappa+|m|+|n|)+w-v}{2\kappa+R'+R}.\end{aligned}",
        460: r"|R'-R|\le\sqrt{(|n|-|m|)^2+(\sqrtw-\sqrtv)^2}.",
        461: r"8\piG\dotE=\dotVR+V\frac{2(\kappa+|m|)\partial_t|m|+\dotv}{2(\kappa+R)}.",
        462: r"E_\kappa=\frac{3V_0a}{8\piG}|K+u^2|,\qquadV=V_0a^3.",
        463: r"2a\frac{\dotu}{N}+u^2+K=-8\piGPa^2\quad\Longrightarrow\quad\dotE_\kappa=-P\dotV.",
        464: r"8\piG\dotE_\kappa=3V_0Nu\big(K+u^2+2a\dotu/N\big).",
        465: r"a_s(t)=1+s(t+t^2/8),\quads=\pm1,\quad|t|\le\tfrac12,\quadN=1.",
        466: r"\rho_s=3\dota_s^2/a_s^2,\qquadP_s=-(2a_s\ddota_s+\dota_s^2)/a_s^2.",
        467: r"\overlineE(t)=\frac{3V_0}{8\piG}(1+t/4)^2,\qquad\overlineE(1/2)=\tfrac{81}{64}\overlineE(0).",
        468: r"\psi=(b/a^2)^2+UV,\quad\chi=4/a^2-3(b/a^2)^2+U^2,\quadB=\operatorname{diag}(\psi,\psi,\chi).",
        469: r"\begin{aligned}m&=2\psi+\chi=\Lambda+L+W,\quadv=\tfrac45(\psi-\chi)^2,\\E_\kappa&=\frac{2\pi^2a^2b}{8\piG}R_\kappa(m,v).\end{aligned}",
        470: r"B=t^{-2}\operatorname{diag}(qr,rp,pq),\quadm=0,\quadv=D/t^4,\quadD=-12pqr/5.",
        471: r"E_\kappa(t;D)=\frac{\pi^2t}{G}\left(\sqrt{\kappa^2+D/t^4}-\kappa\right).",
        472: r"D=s^4(i/S-1),\qquadE_\kappa(t)=\frac{\pi^2t}G\left(\sqrt{\kappa^2+(s/t)^4(i/S-1)}-\kappa\right).",
        473: r"(s/t)^3E(s)<E(t)\le(s/t)E(s)<E(s).",
        474: r"-3<\frac{t\dotE(t)}{E(t)}=-1-\frac{2\kappa}{\sqrt{\kappa^2+D/t^4}}\le-1.",
        475: r"\begin{aligned}tE(t)&=\frac{\pi^2D/G}{\sqrt{D+\kappa^2t^4}+\kappat^2},\\t^3E(t)&=\frac{\pi^2D/G}{\sqrt{\kappa^2+D/t^4}+\kappa}.\end{aligned}",
        476: r"(p,q,r)=\frac1d\big(x(1+x),-x,1+x\big),\quadD(x)=\frac{12x^2(1+x)^2}{5d^3},\quad0\lex\le1.",
        477: r"\begin{aligned}g(D)&=(1+D/s^4)^{-1},\\l&=\max\{g(D_*),z-\varepsilon\},\quadh=\min\{1,z+\varepsilon\}.\end{aligned}",
        478: r"\widehatE=\tfrac12(F(l)+F(h)),\qquad\mathcalR=\tfrac12(F(l)-F(h)).",
        479: r"\mathcalR=\frac{\pi^2t}{2G}\left(\sqrt{\kappa^2+(s/t)^4\frac{\varepsilon}{1-\varepsilon}}-\kappa\right).",
        480: r"\lim_{\varepsilon\downarrow0}\frac{\mathcalR}{\varepsilon}=\frac{\pi^2s^4}{4G\kappat^3}.",
        481: r"X\circY=\tfrac12\big((X+Y)^2-X^2-Y^2\big)=\tfrac12(XY+YX).",
        482: r"\begin{aligned}B&=C+J(H),\\J_{11}&=H_{22}\circH_{33}-H_{23}^2,\quadJ_{12}=H_{13}\circH_{23}-H_{12}\circH_{33}.\end{aligned}",
        483: r"d_a=\tfrac16\sum_j\omega((Y_j+a1)^2).",
        484: r"\begin{aligned}i/S_a-1&=(\omega(T)+a)^2+v_\omega,\\v_\omega&=\omega(T^2)-\omega(T)^2+\tfrac65\sum_{i,j}\omega\big((\operatorname{dev}B)_{ij}^2\big).\end{aligned}",
        485: r"\begin{aligned}H_1&=\operatorname{diag}(X,X,Z),&J(H_1)&=\operatorname{diag}(0,0,1),\\H_2&=\operatorname{diag}(X,Z,X),&J(H_2)&=\operatorname{diag}(0,1,0).\end{aligned}",
        486: r"\mathcalP(Y)=\tfrac14(i/S_{+}(Y)-i/S_{-}(Y))=\omega(Y).",
        487: r"\begin{aligned}D&=B(H+I_3)-B(H)-I_3=(\operatorname{tr}H)I_3-H,\\H&=\tfrac12(\operatorname{tr}D)I_3-D.\end{aligned}",
        488: r"d_a=\omega((3P+a1)^2)=(9+6a)q+a^2.",
        489: r"R(1)=3,\quadR(0)=0,\quadR(1/2)=\sqrt{\kappa^2+3\kappa+9/2}-\kappa>3/2.",
        490: r"U^2=T^2,\qquad(X+\kappa1)^2=\kappa^21+Q+2\kappaU.",
        491: r"U=|T|,\qquadX=\sqrt{Z_\kappa}-\kappa1,\qquade_\kappa(\omega)=\omega(X)/(8\piG).",
        492: r"A\circB=\sum_jf_j(A)f_j(B)Z_j.",
        493: r"J(R^\topHR)=R^\topJ(H)R.",
        494: r"e_x(\omega)=\frac{\omega(D_x^*X_xD_x)}{8\piG},\qquadE_\kappa(\omega)=\inte_x(\omega)\,d\mu(x).",
        495: r"e_x(\omega)=\omega(D_x^*D_x)\,e_\kappa(B_x).",
        496: r"p_0^L(A)=0,\quadp_{m+1}^L(A)=p_m^L(A)+\frac{A-(p_m^L(A))^2}{2L}.",
        497: r"0\le\sqrtA-p_m^L(A)\le\eta_m(L)1,\qquad\eta_m(L)=\frac{2L}{m+2}.",
        498: r"e'=e\left(1-\frac{\sqrtx+p}{2L}\right)\lee-e^2/(2L),\qquade=\sqrtx-p.",
        499: r"\|p_m^L(A)-p_m^L(B)\|\le\frac{m}{2L}\|A-B\|.",
        500: r"2L\big(p_{m+1}^L(A)-p_{m+1}^L(B)\big)=(L1-a)d+d(L1-b)+(A-B).",
        501: r"\|T^2\|\leM^2,\qquad\kappa^2+\|Q\|+2\kappaM\leL^2.",
        502: r"\begin{aligned}Z_n&=\kappa^21+Q+2\kappap_n^M(T^2),\\0&\leZ_n\leZ_\kappa\leL^21,\quad\|Z_\kappa-Z_n\|\le2\kappa\eta_n(M).\end{aligned}",
        503: r"\begin{aligned}n&=\left\lceil2\|D\|^2\kappaMm(m+2)/L\right\rceil,\\A_m&=D^*\big(p_m^L(Z_n)-\kappa1\big)D.\end{aligned}",
        504: r"\begin{aligned}Y_m&=D^*(p_m^L(Z_\kappa)-\kappa1)D,\\\|A_m-Y_m\|&\le\|D\|^2\frac{m\kappa\eta_n(M)}L\le\frac1{m+2}.\end{aligned}",
        505: r"\|j_t(A'_m)-A_m\|\le\frac1{m+2},\qquad\|j_t(A'_m)-Y_m\|\le\epsilon_m=\frac2{m+2}.",
        506: r"\begin{aligned}q_m&=\frac{\mathcalP(A'_m)-\epsilon_m}{8\piG},\\0&\lee_x(\omega)-q_m\le\frac{\eta_m(L)\,\omega(D^*D)+2\epsilon_m}{8\piG}.\end{aligned}",
        507: r"\lim_{m\to\infty}D_{\mathrm{scan}}(w_m\circu)=\int_Xe_x(\omega)\,d\mu(x)\\in[0,\infty].",
        508: r"\inte_x\,d\mu\le\liminf_m\intw_m\,d\mu\le\limsup_m\intw_m\,d\mu\le\inte_x\,d\mu.",
        509: r"B=\operatorname{diag}(1+Z,X,0),\qquadD=(1+Y)/2.",
        510: r"\begin{aligned}d_j^\topHd_j&=N^{-1}\partial_t\mathcalL_{d_j},\\\mathcalL_d(s,x)&=\mathcalL_d(t,x)\\(\foralld,x,\s,t\inJ)\\Longrightarrow\E_\kappa(s)=E_\kappa(t).\end{aligned}",
        511: r"\begin{aligned}ds^2&=-N^2dt^2+A^2dr^2+R^2d\Omega^2,\\T&=N^{-1}\partial_t,\qquadX=A^{-1}\partial_r.\end{aligned}",
        512: r"\begin{aligned}P&=R^{-2}+u^2-b^2,\qquadW=hu-Xb-b^2,\\B&=\operatorname{diag}(P,W,W),\\m&=\mathcalG_{TT}=P+2W,\qquadv=\tfrac45(P-W)^2.\end{aligned}",
        513: r"\begin{aligned}D_0&=Th+h^2-X\alpha-\alpha^2,&D_1&=Tu+u^2-\alphab,\\J_T&=Tb+ub-\alphau,&J_X&=Xu+bu-hb.\end{aligned}",
        514: r"\begin{aligned}\mathcalG_{TT}&=P+2W,&\mathcalG_{XX}&=-2D_1-P,\\\mathcalG_{TX}&=-2J_T,&\mathcalG_{XT}&=-2J_X,\\\mathcalG_{YY}&=\mathcalG_{ZZ}=-D_0-D_1-W.\end{aligned}",
        515: r"\begin{aligned}f_R(x+y)&=f_R(x)+f_R(y),\\\left.\fracd{d\rho}f_R(8\piG\rho/3)\right|_{\rho=0}&=4\piR^3/3.\end{aligned}",
        516: r"M=f_R(P)=\frac{R^3P}{2G}=\frac{R}{2G}(1+U^2-q^2),\qquadU=TR,\quadq=XR.",
        517: r"\begin{aligned}TM&=\tfrac{R^2}{2G}\big(q\mathcalG_{TX}-U\mathcalG_{XX}\big),\\XM&=\tfrac{R^2}{2G}\big(q\mathcalG_{TT}-U\mathcalG_{XT}\big).\end{aligned}",
        518: r"\begin{aligned}TP&=-2u/R^2+2uTu-2bTb,\\XP&=-2b/R^2+2uXu-2bXb.\end{aligned}",
        519: r"TM=-4\piR^2UP_r.",
        520: r"\int_0^L4\piR^2q\,\frac{\mathcalG_{TT}}{8\piG}\,d\ell=f_{R(L)}(P(L)),\qquadq=XR.",
        521: r"\int_0^\alpha3\sin^2x\,w(\cosx)\,dx=\sin^3\alpha\quad(0\le\alpha\le\pi).",
        522: r"\begin{aligned}r\leR,\quadq&=\sqrt{1-cr^2},\qquadN=(3s-q)/2,\\r\geR,\quadq&=N=\sqrt{1-2m_0/r}.\end{aligned}",
        523: r"\begin{aligned}8\piG\rho&=3c,\quad8\piGP_r=3c\frac{q-s}{3s-q},\quadB_{\mathrm{in}}=cI_3,\\B_{\mathrm{out}}&=\frac{m_0}{r^3}\operatorname{diag}(2,-1,-1).\end{aligned}",
        524: r"\begin{aligned}E_{\mathrm{core}}&=\int_0^R\frac{3cr^2}{2Gq}\,dr\ge(1+3x/10)M,\\\int_0^Rq\,\frac{3cr^2}{2Gq}\,dr&=M.\end{aligned}",
        525: r"(1-y)^{-1/2}\ge1+y/2,\qquady=cr^2.",
        526: r"\int|m|\,d\mu<\infty,\qquad\int\frac{v}{\kappa+\sqrtv}\,d\mu<\infty.",
        527: r"\begin{aligned}4((\kappa+a)^2+v)&-(2\kappa+a+b)^2\\&=4\kappaa+2a^2+2b^2+(a-b)^2+4b(\sqrtv-b).\end{aligned}",
        528: r"\tfrac12(a+b)\leR_\kappa(m,v)\lea+b.",
        529: r"v=\frac{36m_0^2}{5r^6},\qquadJ_\kappa(r)=\frac{r^2}{2Gq}\left(\sqrt{\kappa^2+v}-\kappa\right).",
        530: r"J_0(r)\ge\frac{m_0}{Gr},\qquad0\leJ_\kappa(r)\le\frac{36m_0^2}{5G\kappar^4}\quad(\kappa>0).",
        531: r"\mathcalG=R^{-2}\operatorname{diag}(1,-1,0,0),\qquadH=0,\qquadB=R^{-2}\operatorname{diag}(1,0,0).",
        532: r"\lambda_\kappa=4\piR^2\,\frac{R_\kappa(R^{-2},4/(5R^4))}{8\piG}>0.",
        533: r"t=\tau+\tfrac12\sin\tau\sinz,\qquadu=\partial_zt=\tfrac12\sin\tau\cosz.",
        534: r"E_\kappa(\tau)=\lambda_\kappa\!\int_0^{2\pi}\!\sqrt{1-u^2}\,dz,\quad0<E_\kappa(\pi/2)\le\tfrac{15}{16}E_\kappa(0).",
        535: r"M_0=\frac{a(1+u^2)}{2G}>0,\qquadM(\alpha)=M_0\sin^3\alpha,\quad0<\alpha\le\pi/2.",
        536: r"8(1-\delta)(2/3)^3M_0\le\mu(S^3)\le2(1+\delta)M_0.",
        537: r"\sigma(C(x,\alpha))=F(\alpha)=\frac{\alpha-\sin\alpha\cos\alpha}{\pi}.",
        538: r"\int_0^{\cos\alpha}\!(s\tan\alpha)^3\,ds+\int_{\cos\alpha}^1(1-s^2)^{3/2}\,ds=\tfrac34\int_0^\alpha\sin^2t\,dt.",
        539: r"\left|\frac{\mu(C(x,\alpha))}{\sin^3\alpha}-1\right|\le\delta.",
        540: r"\tfrac{3\pi}{2}(1-\delta)\leW\le2(1+\delta).",
        541: r"\int\mu(C(x,\alpha))\,d\sigma(x)=WF(\alpha).",
        542: r"\cos\alpha\,F(\alpha)\le\tfrac{2}{3\pi}\sin^3\alpha\leF(\alpha).",
        543: r"\delta_*=\frac{3\pi-4}{3\pi+4},\qquad\mu_*=W_*\sigma,\qquadW_*=\frac{12\pi}{3\pi+4}.",
        544: r"\frac{2}{3\pi}\le\frac{F(\alpha)}{\sin^3\alpha}\le\frac12.",
        545: r"0\le\mu(A)-c_\delta\sigma(A)\le\tfrac{3\pi+4}{2}(\delta-\delta_*).",
        546: r"\mu(U)F(\alpha)\ge\sigma(K)(1-\delta)\sin^3\alpha.",
        547: r"\begin{aligned}(c_1,R_1,r_1)&=(1/8,1,2),&M_1&=1/16,\\(c_2,R_2,r_2)&=(1/8,2,4),&M_2&=1/2.\end{aligned}",
        548: r"H_1=H_2=0,\quadC_1=C_2=\tfrac1{128}\operatorname{diag}(2,-1,-1).",
        549: r"D=P+\frac{p_x^2-p_t^2}{9P^2},\qquadR=D^{-1/2},\qquadM=\frac{P}{2GD^{3/2}}.",
        550: r"p_t=-3uP,\qquadp_x=-3bP,\qquadD=P+b^2-u^2=R^{-2}.",
        551: r"\widehatP_T(0)=P,\qquad\widehatP_T'(0)=p_t,\qquad\widehatP_X'(0)=p_x.",
        552: r"\widehatP_\gamma'=-2a/R^2+2uu'-2bb'.",
        553: r"R'=(Au+Bb)R,\qquadu'=ATu+BXu,\qquadb'=ATb+BXb.",
        554: r"\frac{d}{ds}\frac{R^3P}{2G}=\frac{R^3}{2G}\big(3(Au+Bb)P+P'\big)=0.",
        555: r"\int\widehatM(y)\,d\nu(y)=f_{R(x)}(P(x))=\frac{R(x)^3P(x)}{2G}.",
        556: r"0\leJ_{d/r^2}(r)\le\frac{36m_0^2}{5Gd\,r^2},\qquad\int_R^\inftyJ_{d/r^2}(r)\,dr<\infty.",
        557: r"D(b^2P,b^3p_t,b^3p_x)=b^2D(P,p_t,p_x).",
        558: r"M=R/4,\qquadP=\frac{1}{16R^2},\qquadp_t=0,\qquadp_x=-\frac{3q}{32R^3}.",
        559: r"M_-=\frac{p_-}{2Gd_+^{3/2}},\qquadM_+=\frac{p_+}{2Gd_-^{3/2}}.",
        560: r"r=D^{-1/2},\qquadR=2r/3,\qquadc=27P/8.",
        561: r"\begin{aligned}\partial_\xi\mathcalM&=\frac{AR^3}{2G}(b\mathcalG_{TT}-u\mathcalG_{XT})=:J,\\\partial_t\mathcalM&=\frac{NR^3}{2G}(b\mathcalG_{TX}-u\mathcalG_{XX}).\end{aligned}",
        562: r"J=\frac{AR^3}{2G}\left[b\,\frac{D_+-D_-}{4}+2u(Xu+bu-hb)\right].",
        563: r"\mathcalG_{XT}=0\quad\text{or}\quad\left(|u|\leb,\quad|\mathcalG_{XT}|\le\mathcalG_{TT}\right).",
        564: r"J=4\piAR^2(XR)\,\frac{\mathcalG_{TT}}{8\piG}.",
        565: r"R\longrightarrow0,\qquadRu\longrightarrow0,\qquadRb\longrightarrow1\quad(\xi\downarrow0).",
        566: r"E_{\mathrm{sph}}=\int_0^\inftyJ(\xi)\,d\xi=\mathcalM(x)=f_{R(x)}(P(x))<\infty.",
        567: r"\begin{aligned}0\le\mathcalM(\xi)&\leE_{\mathrm{sph}},\\E_{\mathrm{sph}}>0&\\Longleftrightarrow\\exists\,\xi>0,\quadJ(\xi)>0.\end{aligned}",
        568: r"z_*\nu=\lambda\quad\Longrightarrow\quadD_{\nu}((\widehatJ_i)_+\circz)=E_{\mathrm{sph}}<\infty.",
        569: r"\mathcalG_{ab}(s,\xi)=0\qquad(s\inU_t,\\xi>L_t,\a,b\in\{T,X\}).",
        570: r"E_{\mathrm{sph}}'(t)=\partial_t\mathcalM(t,x)=\frac{NR^3}{2G}(b\mathcalG_{TX}-u\mathcalG_{XX})(t,x)=0.",
        571: r"D_{\nu_t}((\widehatJ_{i,t})_+\circz_t)=E_{\mathrm{sph}}(t)=E_{\mathrm{sph}}(s)=f_{R(s,x)}(P(s,x)).",
        572: r"E_{\mathrm{sph}}(s)=\frac{R(t,x)^3}{2G}\sqrt{\frac59\left(\frac{i}{S(t,x)}-1\right)}.",
        573: r"i/S-1=\tfrac95P^2,\qquad\frac{R^3}{2G}\sqrt{\tfrac59(i/S-1)}=|\mathcalM|.",
        574: r"R^6\frac{O}{S}=\frac{36}{5}\,G^2E_{\mathrm{sph}}^2.",
        575: r"R^6(i/S-1)-\frac{36}{5}G^2E_{\mathrm{sph}}^2=\frac{R^6}{S}(i-I_t).",
        576: r"F(\xi)=\begin{cases}\xi-\tfrac23\xi^3+\tfrac15\xi^5&0\le\xi\le1,\\8/15&\xi>1.\end{cases}",
        577: r"\begin{aligned}w&=(t+\xi^2)^{1/3},&u&=\frac{2}{3(t+\xi^2)},\\R&=Fw^2,&A&=F'w^2+2\xiRu.\end{aligned}",
        578: r"u'=-3\xiu^2,\qquadh=u-\frac{3\xiRu^2}{A},\qquadXu=(h-u)b,\qquadXb=-b^2.",
        579: r"\begin{aligned}\dotu&=-3u^2/2,&\doth&=u^2/2-hu-h^2,&\dotb&=-ub,\\C&=0,&H&=\operatorname{diag}(h,u,u),&B&=\operatorname{diag}(u^2,hu,hu).\end{aligned}",
        580: r"\mathcalG=\operatorname{diag}(8\piG\rho,0,0,0),\qquad8\piG\rho=u^2+2hu=\frac{3u^2F'w^2}{A}.",
        581: r"ds^2=-dt^2+(dR-uR\,dt)^2+R^2d\Omega^2.",
        582: r"\mathcalM(t,\xi)=\frac{R^3u^2}{2G}=\frac{2F(\xi)^3}{9G},\qquadE_{\mathrm{sph}}(t)=\frac{1024}{30375G}.",
        583: r"J=\frac{AR^2}{2G}(u^2+2hu)=\frac{2F^2F'}{3G}=\partial_\xi\mathcalM.",
        584: r"h=-u/2,\qquadS=\frac{i}{1+9u^4/5},\qquadO=i-S.",
        585: r"\frac{O(t,\xi)}{S(t,\xi)}=\frac{36}{5R(t,\xi)^6}\left(\frac{1024}{30375}\right)^2.",
        586: r"\int_0^1J\,d\xi=\int_0^13y^2J(t,y^3)\,dy=\left.\frac{R(\partial_tR)^2}{2}\right|_{\xi=2}.",
        587: r"\rho_r=\tfrac12(1+r\cdot\sigma),\quad|r|\le1,\quadM=a\,1+w\cdot\sigma,\quad\langleM\rangle_r=a+w\cdotr.",
        588: r"2I=\max_{a,w}\{2w\cdotd-a^2-|w|^2-2a\,w\cdotm\}=|d|^2+\frac{(m\cdotd)^2}{1-|m|^2}.",
        589: r"\dotr=2k\timesr,\qquad\dots=2l\timess,\qquad(r\cdots)^{\displaystyle\cdot}=2(k-l)\cdot(r\timess).",
        590: r"I=\tfrac14(1-r\cdots),\qquad\dotI=-\tfrac12(k-l)\cdot(r\timess).",
        591: r"B=C+\operatorname{cof}H,\qquadm_B=\operatorname{tr}B,\qquadv_B=\tfrac65\|B-m_B1/3\|_F^2.",
        592: r"D=(m_B+\alpha)^2+v_B+\ell^2\big[(\langleT\rangle-b)^2+\operatorname{Var}T\big].",
        593: r"S=\fracI{1+D},\qquadO=\frac{DI}{1+D},\qquadS+O=I.",
        594: r"(\alpha,\ell,b)=(0,1,0),\(1,1,0),\(-1,1,0),\(0,2,0),\(0,1,1).",
        595: r"I=\frac2{1/S_++1/S_--2/S_0},\qquadD_j=I/S_j-1.",
        596: r"\begin{aligned}m_B&=(D_+-D_-)/4,&\langleT^2\rangle&=(D_2-D_0)/3,\\\langleT\rangle&=(1+D_0-D_b)/2,&v_B&=D_0-\langleT^2\rangle-m_B^2.\end{aligned}",
        597: r"K_\alpha=\tfrac13\left(\frac4{S(\alpha,1,b)}-\frac1{S(\alpha,2,b)}\right),\qquadW=\max(K_\kappa,K_{-\kappa}).",
        598: r"1+(\kappa+\gammae)^2=iW\quad\Longleftrightarrow\quadi=I.",
        599: r"e_\kappa=\frac{\sqrt{iW-1}-\kappa}{\gamma}=\frac{\sqrt{(\kappa+|m_B|)^2+v_B}-\kappa}{\gamma}.",
        600: r"E_\kappa=\int_\Sigmae_\kappa\,dV\\in[0,\infty].",
        601: r"\dotx=F(x)+u,\qquadu(t)=0,\quadt\inJ.",
        602: r"\begin{aligned}ds^2&=-dt^2+\sum_ia_i^2\,dx_i^2,\quadY_i=1/a_i,\quadn=\prod_iY_i=1/V,\\K&=A_0+\sum_iY_iA_i=K_0\,1+k\cdot\sigma,\qquadU=\langleK\rangle_r.\end{aligned}",
        603: r"\rho=nU,\qquadp_i=-n\,\partial_{\loga_i}U\rvert_r=nY_i\langleA_i\rangle_r,\qquadT=nY_1A_1.",
        604: r"\begin{aligned}\dotY_i&=-h_iY_i,\quad\dotr=2k\timesr,\quadQ(t_0)=\rho(t_0),\\\doth_i&=-\thetah_i+p_i+\tfrac12(\rho-\textstyle\sum_jp_j).\end{aligned}",
        605: r"\dotU=-V\sum_ih_ip_i,\qquad\dot\rho=-\theta\rho-h\cdotp,\qquad(Q-\rho)^{\displaystyle\cdot}=-2\theta(Q-\rho).",
        606: r"p_i=-(\doth_j+\doth_k+h_j^2+h_k^2+h_jh_k),\quadq_i=\frac{p_i}{nY_i},\quad\mathcal{J}=(Y,h,\doth,\dotq).",
        607: r"A=Q/n-K_0=k\cdotr,\quadB=w\cdotq-A_w^0=u\cdotr,\quadC=w\cdot\dotq=2(u\timesk)\cdotr.",
        608: r"r=\frac{(|u|^2A-k\cdotu\,B)k+(|k|^2B-k\cdotu\,A)u+(C/2)u\timesk}{|u\timesk|^2}.",
        609: r"(\exists\,i,\v_i\timesk\ne0)\quad\lor\quad\det(v_1,v_2,v_3)\ne0.",
        610: r"r_\pm=\pmr,\qquadh=(1,nK_0,0),\qquadQ=\rho=nK_0.",
        611: r"|u\timesk|^2=g^2,\qquadA_\pm=B_\pm=0,\qquadC_\pm=\mp2g.",
        612: r"I((\mathcal{J}_t)_*\mu,(\mathcal{J}_t)_*\eta)=I(\mu,\eta),\qquadI(\mu,\eta)>0\\Longleftrightarrow\\mu\ne\eta.",
        613: r"A_0=0,\(A_1,A_2,A_3)=(1+X,1+Y,1),\quadh=(0,1,3),\quadr_\pm=(0,0,\pm1).",
        614: r"p=(1,1,1),\quad\doth=(1,-3,-11),\quad\operatorname{Var}T=1,\quad\dotq_\pm=\pm(2,-2,0).",
        615: r"b=(h_2h_3,h_3h_1,h_1h_2),\quadQ=\sumb_i,\quadv_B=\tfrac65(|b|^2-Q^2/3),\quadV=\proda_i.",
        616: r"E_\kappa=\fracV\gamma(\sqrt{iW-1}-\kappa)=\fracV\gamma\left(\sqrt{(\kappa+|Q|)^2+v_B}-\kappa\right).",
        617: r"E_\kappa\ge|U|,\qquad(E_\kappa-|U|)(E_\kappa+|U|+2\kappaV)=V^2v_B.",
        618: r"I_s=I_t=\tfrac12(r_1^2+r_2^2),\qquadr_3(t)=\epsilon\sqrt{\nu-2I_s}.",
        619: r"U(t)=K_0(Y(t))+k_3(Y(t))\,\epsilon\sqrt{\nu-2I_s},\qquadQ(t)=U(t)/V(t).",
        620: r"\begin{aligned}\dotQ&=-\thetaQ-h\cdotp,\qquad\dotb_i=\doth_jh_k+h_j\doth_k,\\\dotv_B&=\tfrac{12}5(b\cdot\dotb-Q\dotQ/3).\end{aligned}",
        621: r"\dotE_\kappa=\thetaE_\kappa+\fracV\gamma\,\frac{2(\kappa+Q)\dotQ+\dotv_B}{2\sqrt{(\kappa+Q)^2+v_B}}.",
        622: r"r_\pm=\pm(d,-d,z),\qquad2d^2+z^2=1,\qquad\tfrac12(\rho_++\rho_-)=\tfrac12\,1.",
        623: r"\begin{aligned}\doth&=(1+d,-3-d,-11),\quad\dotQ=-16+d,\quad\dotv_B=-528/5-24d,\\E_0(0)&=9/\sqrt5,\qquad\dotE_0(0)=-(4+d)\sqrt5.\end{aligned}",
        624: r"Z_t=\left(\frac{E_0(t)-9/\sqrt5}{t}+4\sqrt5\right)^2,\qquad\mathcal{A}_t=\{Z_t>1\}.",
        625: r"T=V(\phi)(\tfrac34\,1+\tfrac12Z),\quadK=a^3T,\quadL(r)=\tfrac34+\tfrac12r_3,\quad\langleT\rangle=L(r)V.",
        626: r"\begin{aligned}\rho&=y^2/2+LV,\quadp=y^2/2-LV,\quad3h^2=\rho,\quad2\doth=-3h^2-p,\\\dota&=ha,\quad\doty=-3hy-LV'(\phi),\quad\dotr=a^3V\,e_3\timesr.\end{aligned}",
        627: r"\partial_t\langleT\rangle=LV'y,\qquad\partial_t(y^2/2)=-3hy^2-LV'y,\qquad\dot\rho=-3h(\rho+p).",
        628: r"f=-6-(2xL_2+2xL_1+x^2)/8,\qquadV=3f^2-L_2^2/2\ge36.",
        629: r"\begin{aligned}\phi_b(t)&=\begin{cases}0&t\leb,\\\exp(-1/(t-b))&t>b,\end{cases}\qquadh_b=f(\phi_b),\quada_b=\exp\int_0^th_b\,dt,\\\Theta_b&=\int_0^ta_b^3V(\phi_b)\,dt,\qquadr_b=(\tfrac{\sqrt3}2\cos\Theta_b,\tfrac{\sqrt3}2\sin\Theta_b,\tfrac12).\end{aligned}",
        630: r"\langleT\rangle=V\ge36,\qquad\operatorname{Var}T=3V^2/16,\qquad|\dotr|=\sqrt3\,a_b^3V/2>0.",
        631: r"R_b(s)=R_c(s)\quad(s\leb),\qquad3h_b(c)^2>3h_c(c)^2.",
        632: r"F_s(R_b(s),R_c(s))=0<F_c(R_b(c),R_c(c))\qquad(s\leb).",
        633: r"(S+O)_s=0,\qquad(S+O)_c=\tfrac12.",
        634: r"\begin{aligned}ds^2&=-dt^2+a^2d\Omega_3^2,\quadK=V_*a(3\,1+Z),\\T&=K/(V_*a^3),\qquad\rho=(3+r_3)/a^2.\end{aligned}",
        635: r"\dota=v,\qquad\dotr=2V_*a\,e_3\timesr,\qquad\frac{3(1+v^2)}{a^2}=\langleT\rangle.",
        636: r"I_s=I_t=\tfrac12(r_1^2+r_2^2),\quad\nu_s=\nu_t,\qquad\nu_s-2I_s=r_3(t)^2.",
        637: r"r_3(t)=\sqrt{\nu_s-2I_s}=3v(t)^2,\qquada(t)^4\operatorname{Var}T(t)=1-\nu_s+2I_s.",
        638: r"\begin{aligned}E_\kappa(t)&=V_*a(t)\big(3+\sqrt{\nu_s-2I_s}\big)\\&=3V_*a(t)(1+v(t)^2)=\langleK(a(t))\rangle_{r(t)}.\end{aligned}",
        639: r"\frac{E_\kappa(t)}{E_\kappa(s)}=\frac{a(t)}{a(s)},\qquada\\text{constant}\\Longrightarrow\E_\kappa=6\pi^2a.",
        640: r"I=\tfrac12\left[\nu-\left(\frac{E_\kappa}{V_*a}-3\right)^2\right],\qquad\frac{E_\kappa}{V_*a}-3\ge0.",
        641: r"(v,r)=(1/4,(1/2,0,3/16)),\qquad(1/2,(1/2,0,3/4)).",
        642: r"a=A+vt,\qquad\ddota=0,\qquad\mathcal{G}_{ii}=-\frac{1+v^2+2a\ddota}{a^2}=-\rho/3=p.",
        643: r"\dotV=3V_*a^2v,\qquad\dotE_\kappa=-p\dotV.",
        644: r"\Theta=V_*(2At+vt^2),\qquadr=(u\cos\Theta,u\sin\Theta,3v^2),\qquadI_{\mathrm{mirror}}=u^2/2.",
        645: r"I_{\mathrm{loc}}(t)=\tfrac14\left(1-\tfrac{\sqrt7}4\cos(V_*t^2/2)\right),\qquadt_*=\sqrt{2\pi/V_*}.",
        646: r"\begin{aligned}K_{\mathrm{at}}&=\mu(2\,1+Z),\qquadr=(u\cos2\mu\tau,u\sin2\mu\tau,z),\\U_{\mathrm{at}}&=\langleK_{\mathrm{at}}\rangle-p(w-1/n),\qquad\rho=n\mu(2+z).\end{aligned}",
        647: r"\begin{aligned}ds^2&=-N^2dt^2+a^2(d\chi^2+\sin^2\chi\,d\Omega_2^2),\\N&=1+\tfrac12\sint\cos\chi,\qquad\tau=t+\tfrac12(1-\cost)\cos\chi.\end{aligned}",
        648: r"\frac{d\psi}{d\tau}=\tfrac32(1+p/\rho),\qquadp/\rho=-1+\frac{2}{3(1+\lambda\sin\psi/2)}.",
        649: r"\mathcal{G}=\operatorname{diag}(3/a^2,p,p,p),\qquadp=-3/a^2+2/(a^2N),\qquadN(\rho+p)=2/a^2.",
        650: r"\mathcal{R}=\frac{12}{a^2}-\frac6{a^2N},\qquad\frac{d\mathcal{R}}{ds}\rvert_0=\frac{3}{2a^2}\,\frac{dt}{ds}\rvert_0\ne0.",
        651: r"S(0)=2/65,\quadS(\pi/2)=50/1481,\qquadS+O=1/2,\quadE_\kappa=6\pi^2.",
        652: r"E_\kappa=V_*a^3\,n\mu\big(2+\epsilon\sqrt{\nu-2I}\big)=6\pi^2a.",
        653: r"\begin{aligned}D_{\alpha\ell}&=\omega[(X+\alpha1+\ellT)^2]+R\\&=B+\alpha^2+2\alphax+\ell^2F+2\ellJ+2\alpha\ellf,\\B&=\omega(X^2)+R,\quadx=\omega(X),\quadF=\omega(T^2),\quadf=\omega(T),\quadJ=\tfrac12\omega(XT+TX).\end{aligned}",
        654: r"\begin{aligned}D_{\alpha\ell}&=(x+\alpha+\ellf)^2+\operatorname{Var}X+R+\ell^2\operatorname{Var}T+2\ell(J-xf),\\S&=I/(1+D_{\alpha\ell}),\quadO=ID_{\alpha\ell}/(1+D_{\alpha\ell}).\end{aligned}",
        655: r"(\alpha,\ell)=(0,1),(0,-1),(0,2),(1,1),(-1,1),(1,-1).",
        656: r"\begin{aligned}I&=\frac{2}{1/S_4+1/S_5-2/S_1},\qquadJ=(D_1-D_2)/4,\\F&=(2D_3-3D_1+D_2)/6,\quadB=(D_1+D_2)/2-F.\end{aligned}",
        657: r"x+f=(D_4-D_5)/4,\qquadx-f=(D_6-D_2-1)/2.",
        658: r"\mathcal{D}(i)=\tfraci8\left(\frac1{S_{++}}-\frac1{S_{-+}}+\frac1{S_{+-}}-\frac1{S_{--}}\right)=\fraciI\,\omega(X).",
        659: r"\dotU=L(t)U,\quadU(t_0)=1,\quad\partial_\varepsilon[(1+\varepsilonL)^*(1+\varepsilonL)]_{\varepsilon=0}=-\Phi(t).",
        660: r"L^*+L=0,\qquad\partial_t(U^*U)=0,\qquadU^*U=UU^*=1.",
        661: r"Y_t=U_tYU_t^*,\quadU_t^*Y_tU_t=Y,\qquadS_t+O_t=I(p,q).",
        662: r"L_\kappa=\kappa^21+P(B)+2\kappa\sqrt{Q^2},\qquadX=D_V^*\sqrt{L_\kappa}\,D_V-\kappaD_V^*D_V.",
        663: r"E_\kappa(t)=\int\frac{\omega(X_t)}{\gamma}\,d\mu.",
        664: r"\frac{d}{dt}(U^*XU)=U^*(\dotX+[X,L])U.",
        665: r"\dotX=DX_{(Y,h)}\big((-Y_ih_i)_i,(\doth_i)_i\big).",
        666: r"U^*Z_gU=Z_dZ_g,\qquadU^*X_dU=X_dX_g.",
        667: r"|\Phi_\pm\rangle=\tfrac1{\sqrt2}(|00\rangle\pm|11\rangle),\quadD_{0\ell}=(1+\ell)^2,\quadS_{0,-1}=\tfrac12,\quadS_{0,1}=\tfrac1{10}.",
        668: r"\operatorname{Var}Y\geg^2(1-z^2)/N,\qquad\operatorname{Var}\widehat\rho\ge(1-z^2)/(Na^4).",
        669: r"\operatorname{Var}Y-\frac{g^2(1-z^2)}N=\mathbbE\left[v_x+\left(f_x-\mathbbEY-gC_x/N\right)^2\right].",
        670: r"N=(3s-f)/2,\qquadp=\rho(f-s)/(3s-f),\qquad\tau=N(r)t.",
        671: r"M=\frac{cR^3}{2G}=\frac{4\piR^3}{3}\,n\mu(2+\epsilon\sqrt{\nu-2I}).",
        672: r"E_{\mathrm{proper}}-M=4\pi\rho\int_0^Rr^2(1/f(r)-1)\,dr\\ge\\frac{3c^2R^5}{20G}>0.",
        673: r"\begin{aligned}K_{\mathrm{at}}&=\tfrac{2}{3G}(2\,1+Z),\qquadc=\sqrt{2+z},\\r&=(u\cos(4t/(3G)),u\sin(4t/(3G)),z).\end{aligned}",
        674: r"F(x)=\begin{cases}x-2x^3/3+x^5/5&0\lex\le1,\\8/15&x>1,\end{cases}\qquadR=F(x)(s+x^2)^{2/3},\quadA=\partial_xR.",
        675: r"\begin{aligned}ds^2&=-dt^2+A^2dx^2+R^2d\Omega_2^2,\qquadn=F^2F'/(4\piAR^2),\\U&=\frac{2}{3(s+x^2)},\qquad\frac{\dotR}R=cU,\qquad\frac{\dotA}A=c(U-3xRU^2/A).\end{aligned}",
        676: r"M=\frac{1024}{30375G}(2+\epsilon\sqrt{\nu-2I}),\qquadI=u^2/2,\quad\nu=u^2+z^2.",
        677: r"M=\frac{R^3(cU)^2}{2G}=\frac{R^3}{2G}\sqrt{\tfrac59(iK_0-1)},\qquadR^6v_B=\tfrac{36}5G^2M^2.",
        678: r"A=F'(s+x^2)^{2/3}+2xRU,\qquadd=\frac{F'(s+x^2)^{2/3}}A\in(0,1),\qquadB=(cU)^2.",
        679: r"\begin{aligned}m_B&=3Bd,\qquadv_B=\tfrac95B^2(1-d)^2,\\T&=3U^2d(2\,1+Z),\qquad\langleT^2\rangle=9U^4d^2(5+4z).\end{aligned}",
        680: r"M(x)=\frac{R^3}{2G}\left(\frac{m_B}3+\sqrt{5v_B/9}\right)=\frac{2c^2F^3}{9G},\qquad\partial_tM(x)=0.",
        681: r"\frac{18}{11}B^2\leD\le21B^2,\qquad\frac{72}{11}G^2M(x)^2\leR^6D\le84G^2M(x)^2.",
        682: r"M_{\mathrm{total}}<\infty\quad\Longleftrightarrow\quad\sup_{x>0}R^6D<\infty.",
        683: r"F_1=\frac{x}{\sqrt{1+x^2}},\quadM_1=\frac{2c^2}{9G},\qquadF_2=x,\quadM_2=+\infty.",
        684: r"U_{\parallel}=4\piL\,\langleT\rangle,\qquadU_{\mathrm{iso}}=4\piLA\,\langleT\rangle.",
        685: r"\begin{aligned}(\rho,p_1,p_2,p_3)&=(1,-1,0,0),&E_\kappa&=+\infty,\\(\rho,p_1,p_2,p_3)&=(1,-1,-1,-1),&E_\kappa&=0.\end{aligned}",
        686: r"m_B=1,\quadv_B=4/5,\quad\langleT^2\rangle=5/4,\quadS(0,1,0)=10/81,\quadI=1/2.",
        687: r"E([0,N))=E(\varnothing)+Nm\leE(\mathbbR)\qquad(N\in\mathbbN).",
        688: r"E([0,\infty))=m+E([1,\infty))=m+E([0,\infty)).",
        689: r"K=V_*g(a)B,\qquadT=\frac{g(a)}{a^3}B,\qquadW=-\frac{g'(a)}{3a^2}B.",
        690: r"\dotr=2V_*g(a)e_3\timesr,\qquad3a(1+v^2)=g(a)(3+r_3).",
        691: r"\begin{aligned}E_\kappa(t)&=3V_*a(t)(1+v(t)^2)\\&=V_*g(a(t))\big(3+\sqrt{\nu_s-2I_s}\big)=\langleK\rangle_t>0.\end{aligned}",
        692: r"\frac{E_\kappa(t)}{E_\kappa(s)}=\frac{g(a(t))}{g(a(s))},\qquada(t)=a(s)\\Longrightarrow\E_\kappa(t)=E_\kappa(s).",
        693: r"\dotE_\kappa=-p\,3V_*a^2v.",
        694: r"3(1+v^2+2a\dotv)=g'(a)(3+r_3),\qquad-\frac{1+v^2+2a\dotv}{a^2}=p.",
        695: r"\begin{aligned}b(a)&=\begin{cases}0&a\le1,\\e^{-1/(a-1)}&a>1,\end{cases}\\g_j(a)&=a(1-jb(a)/5),\qquadF_j(a)=\tfrac12\sqrt{1-jb(a)}.\end{aligned}",
        696: r"0<F_j,\quad0<ag_j'\leg_j\lea,\quad-\rho/3\lep<0,\qquad\rho=\langleT\rangle.",
        697: r"\begin{aligned}\theta_j(t)&=2V_*\int_0^tg_j(a_j(x))\,dx,\\r_j(t)&=\tfrac14(\sqrt7\cos\theta_j,\sqrt7\sin\theta_j,3).\end{aligned}",
        698: r"\dota_j=F_j(a_j),\qquad\dotr_j\ne0,\qquad\operatorname{Var}T_j>0,\qquadI_{\mathrm{m}}=7/32.",
        699: r"R_j=(a_j,\dota_j,\theta_j,r_j,K_j,T_j,W_j).",
        700: r"\begin{aligned}a_1(t)&=a_0(t)=1+t/2\qquad(t\le0),\\1<a_1(t)&<a_0(t)=1+t/2\qquad(t>0).\end{aligned}",
        701: r"\begin{aligned}E_j(t)&=\tfrac{15}{4}V_*g_j(a_j(t)),\\E_1(t)&<E_0(t),\qquad\frac{E_1(t)}{a_1(t)}<\frac{E_0(t)}{a_0(t)}\quad(t>0).\end{aligned}",
        702: r"\omega_{j,r}(X)=\operatorname{tr}(\rho_rX_j),\quadH(a)=(K_0(a),K_1(a)),\quadL=(1,-1).",
        703: r"I_{\mathrm{full}}=\tfrac12,\qquadE_j(t)=\omega_{j,r_j(t)}(H(a_j(t))).",
        704: r"a>1\qquad\text{or}\qquadX_0=X_1.",
        705: r"\begin{aligned}N&=\frac{B^{-1}}{V_*(g_1(a)-g_0(a))},\\X&=\underline{X_0}+(H-\underline{K_0})\,\underline{N(X_1-X_0)}.\end{aligned}",
        706: r"I_{\mathrm{full}}=\tfrac12,\qquadI_{\mathrm{acc}}=\begin{cases}0&\quadt\le0,\\\tfrac12&\quadt>0,\end{cases}\qquadI_{\mathrm{m}}=\tfrac7{32}.",
        707: r"x_j=V_*g_j(a),\qquad\Delta=x_0-x_1=V_*ab(a)/5>0.",
        708: r"2\epsilon<\Delta,\qquad\lim_{a\downarrow1}\Delta^{-1}=+\infty.",
        709: r"S=\sup_xF(x,x),\qquadO=\sup_zF(Dz,-z).",
        710: r"S=I/(1+D),\qquadO=DI/(1+D),\qquad0\leS+O=I\le1/2.",
        711: r"D(\alpha,l)=\omega[(X+\alpha\mathbf1+lT)^2]+R,\qquadR\ge0.",
        712: r"M=V(Q-\Lambda)/\gamma=\omega([d]+[c+Bk]+u(u+2)[k]).",
        713: r"f=-\omega(\{c,k\}_+)+p,\qquadU=\cos(fh)\mathbf1+i\sin(fh)B.",
        714: r"\omega([d])+u|f|\leM.",
        715: r"h_i=N_{n_i}(s_i)\Deltat_i,\qquad|f_i|h_i\leW_{n_i}\Deltat_i/u.",
        716: r"\sum_{n\inE}a_n(m)/W_n\le2T/u,\quad\|F_m^{\pm1}x-F_{m,n}^{\pm1}x\|\lea_n(m)\|x\|.",
        717: r"\sum_nW_n^{-1}=\infty\quad\lor\quad\sum_nd_n=\infty.",
        718: r"G^{-1}x=G^2x-(4\cos^2\theta-1)(Gx-x).",
        719: r"T\ge\sum_{n\gej+1}\max(d_n,r/W_n),\qquadr=\deltau/(4\|x\|).",
        720: r"ds^2_{\mathrm{rad}}=-N^2dt^2+m^2dx^2,\qquadF'(x)=m/N.",
        721: r"\lim_{x\to\infty}F(x)=\infty.",
        722: r"\|F_l^{\pm1}x-F_i^{\pm1}x\|\le2B_0(t_l-t_i)\|x\|.",
        723: r"\xi_\pm=e^{i\piZ/4}(\pme_0+e_1)/\sqrt2,\qquadp_0=0,\quadp_{i\ge1}=1/2.",
        724: r"h_i=\max(d_i,\pi\alpha_i/(8W_i)),\quadw_i=\pi/(8h_i),",
        725: r"k=\sqrt{w_i},\quadc=-2k,\quadd=\sqrt{W_i-(\alpha_i-1)w_i}.",
        726: r"F(\lambda\mathbf1+K)=\lambda\mathbf1+LKL^*.",
        727: r"ds^2=-N^2dt^2+dx^2+d\Omega_2^2,\qquadG_{\hata\hatb}=\operatorname{diag}(1,-1,N''/N,N''/N).",
        728: r"A=\pi(3q^2-2q^3)/2,\quadf=A',\quadH_{\mathrm{op}}=(V+p_if)\mathbf1-fB_i.",
        729: r"\lim_{t\uparrow4}I_t=1/2,\qquadI_{\mathrm{end}}=0.",
        730: r"x_*=P_u-P_v,\quadI=(1-|\langleu,v\rangle|^2)/2,\quad\fracd{dt}\langleu,v\rangle=0.",
        731: r"Pu=Pv,\qquad\langleP^\perpu,P^\perpv\rangle=0,\qquadp=\|Pu\|^2=\sqrt{1-2I}.",
        732: r"M=b+(53-24\sqrt{1-2I})g.",
        733: r"v_J=\tfrac65\|J-Q\mathbf1/3\|_F^2,\quadE_\kappa=\frac1\gamma\int\big(\sqrt{(\kappa+|Q|)^2+v_J}-\kappa\big)\,dV.",
        734: r"E_\kappa(t)=3V_0a_t(1+v_t^2)=b(a_t)+C_sg(a_t).",
        735: r"P=-\frac{b'+C_sg'}{3V_0a^2},\qquad\dotE_\kappa=-3V_0a^2vP.",
        736: r"g=V_0a/20,\qquadb=V_0a[19/20+3(a-1)\sqrt{(a-1)_+}].",
        737: r"q=(dt/4)_+,\quada=1+q^4,\quadv=dq^3,\quad\dotv=3q^2/4.",
        738: r"\rho=3(1+v^2)/a^2,\qquadP=-(1+v^2+2a\dotv)/a^2.",
        739: r"\dotA_j=b+jg\quad(j=29,53),\qquad0<\dotA_{53}-\dotA_{29}=24g\le2E_\kappa.",
        740: r"\|D_t\|\leb+53g\le(53/29)M=(159/29)V_0a(1+v^2).",
        741: r"\dota=v,\qquad\dotv=-(1+v^2+a^2P)/(2a).",
        742: r"b=b_0+\sum_iB_iy_i,\qquadg=g_0+\sum_iG_iy_i.",
        743: r"p_i=-a_i\partial_{a_i}M/V=A_iy_i/V,\qquad\dotM=-V\sum_ih_ip_i.",
        744: r"\doty_i=-h_iy_i,\qquad\doth_i=-\thetah_i+p_i+(\rho-\sum_jp_j)/2.",
        745: r"\dot\rho=-\theta\rho-\sum_ih_ip_i,\qquad\fracd{dt}[V^2(Q-\rho)]=0.",
        746: r"v_J=\tfrac25\sum_{i<j}(w_i-w_j)^2,\qquadE_\kappa=\sqrt{(\kappaV+M)^2+V^2v_J}-\kappaV.",
        747: r"(E_\kappa-M)(E_\kappa+M+2\kappaV)=V^2v_J.",
        748: r"\dotE_\kappa=\thetaE_\kappa+V[2(\kappa+Q)\dotQ+\dotv_J]/(2D).",
        749: r"E_0=\sqrt{657/5},\qquad\dotM=-987/50,\qquad\dotE_0=-61029/(250\sqrt{657/5}).",
        750: r"r_j(t,x)=N_t(x)^{-1}\partial_t\logL_t(x,v_j).",
        751: r"q_t=\Lambda+\gamman_t[b_t+(53-24\sqrt{1-2i})g_t].",
        752: r"E_\kappa(s)=\mathcalE_s(i)=\mathcalE_t(i)=E_\kappa(t).",
        753: r"(A+B)/2\le\gamma\varepsilon_\kappa\leA+B.",
        754: r"4\pi(\sqrt{(\kappa+1)^2+4/5}-\kappa)>0.",
        755: r"\ell(b)=(\rho-\sigma)(b)/2,\quadQ(b)=(\rho+\sigma)(b^2)/2,\quadI=\sup_b[\ell(b)-Q(b)/2].",
        756: r"F_m(b,d)=\ell(b)-[Q(b)+mQ(d)]/2.",
        757: r"\begin{aligned}S&=\sup_{b\inV}F_m(b,b),\\O&=\inf_{b\inV}\sup_{x,y}\big[F_m(b+x,b+y)-F_m(b,b)\big].\end{aligned}",
        758: r"S=S_0/(1+m),\quadO=I-S_0+mS_0/(1+m),\quad0\leS+O=I\le1/2.",
        759: r"T=[d]+[c+Bk]+u(u+2)[k],\qquadm=\langle(X+\lambdaT+\alpha\mathbf1)^2\rangle+R.",
        760: r"M=D+C+(1+u)^2K+J_c,\quadf=-\langlec^*k+k^*c\rangle.",
        761: r"D+(u+1-A)|f|\leM.",
        762: r"M-D\ge2(1+u)\sqrt{CK}-2A\sqrt{CK}.",
        763: r"\begin{aligned}M(r)&=M+2[C-(1+u)^2K]r+\mur^2/2,\\\mu&=2[C+(1+u)^2K-J_c]\ge0.\end{aligned}",
        764: r"(M+\Pi)\xi_{tt}=\partial_zM'(\partial_z\xi).",
        765: r"D/2+(1+u)|f|\leM.",
        766: r"M+\mu/2=D+2C+2(1+u)^2K\geD+2(1+u)|f|.",
        767: r"t_n=\tfrac\pi2(1-2^{-n}),\quad\delta_n=2^{-n-1},\quadr_n=\sqrt{\delta_n(2-\delta_n)}.",
        768: r"1-A_n=\delta_n,\quadM_n=1,\quadf_n=1/\delta_n,\quadf_n(t_{n+1}-t_n)=\pi/2.",
        769: r"(v,r)\to(w,r-d_e),\qquadv,w\inF_e,\quadd_e\ler.",
        770: r"\#\{v:b(v)\ler\}<\infty,\qquad|b(v)-b(w)|\led_e\quad(v,w\inF_e).",
        771: r"b(z)=\inf\{v+t:t\ge0,\z\inB(\{v\},t)\}.",
        772: r"R=\cos\theta\,\mathbf1+i\sin\theta\,B,\qquadUx=RxR^*,\qquadB^*=B=B^{-1}.",
        773: r"K(S,T)=\{e:F_e\capB(S,T)\ne\varnothing\}.",
        774: r"U^{-1}x=U^2x-(4\cos^2\theta-1)(Ux-x).",
        775: r"\max(|f_{ie}|,N_{ie}|f_{ie}|)\leC_e=\barM_e\barN_e/a_e.",
        776: r"\|U_{K,m}^{\pm1}x-U_{K,n}^{\pm1}x\|\le2\|x\|\sum_{e\inK}C_e\sum_{i=n}^{m-1}\Delta_i.",
        777: r"\|UVx-x\|\le\|(U-U_n)Vx\|+\|Vx-U_n^{-1}x\|\to0.",
        778: r"ds^2=-N(t,x)^2dt^2+dx^2+d\Omega^2,\quadN(t,0)=1,\quadN_x(t,0)=s(t)\ge0.",
        779: r"W(\tau)=e^{[a-N^{-q}(b+c)]\tau}M((b-c)\tau)/V.",
        780: r"M=V,\quadC=(1+u)^2K,\quadN_{xx}=N^{1-q}.",
        781: r"N_x^2\le\maxs^2+2\logN,\qquadN\leA(1+x)[1+\log(1+x)].",
        782: r"\barN_j\Delta_n\ge\pi,\qquadf=\pi/(2\barN_j\Delta_n)\le1/2.",
        783: r"\begin{aligned}Z&=\tfrac{\sqrt3}{2}\sum_{\ell\ge0}2^{-\ell}e_{\ell+2},\qquadx_i=(Z+e_i)/\sqrt2,\\B_j&=\mathbf1-\tfrac25(e_j-2e_{j+1})(e_j-2e_{j+1})^*.\end{aligned}",
        784: r"k=-c=\sqrt{f/(2p_j)}P_j,\qquadd=\sqrt{4\pi-2f/5}\,\mathbf1.",
        785: r"mp_j=(2f/5)^2(1-p_j),\quadS_{nj}=\frac{3}{8(1+m)},\qquadO_{nj}=mS_{nj}.",
        786: r"\barN_jf=2^{n-1},\quadf\ge1/4,\quadm\longrightarrow\infty,\quad(S_{nj},O_{nj})\longrightarrow(0,3/8).",
        787: r"\partial_tn+\partial_xj=0,\qquad|j|<Nn.",
        788: r"N^2=1+(x-a(t))^2,\quadj=a'n,\quad|a'|<1.",
        789: r"\zeta=x+\frac{n_x}{4n^{3/2}}=a(t),\qquada'=j/n.",
        790: r"a(t)=\begin{cases}\tfrac14\exp(1/(t+1)),&t<-1,\\0,&t\ge-1.\end{cases}",
        791: r"16n^{5/2}(1-\sqrtn)-\nabla_\mun\,\nabla^\mun=(a')^2/8.",
        792: r"I_\pm=p_\pm(t)\cos^2(z/2)+q_\pm(t)\sin^2(z/2)+r_\pm(t)\sinz.",
        793: r"|a(t)-b(t)|\lee^{|t-s|}|a(s)-b(s)|.",
        794: r"F_z(t,z)=\tfrac12[F(t,z+\pi/2)-F(t,z-\pi/2)],\qquad|F_z|\le1.",
        795: r"\omega(1)=1,\qquad\omega(b^*b)\ge0.",
        796: r"S_s+O_s=S_t+O_t.",
        797: r"(Ub)(\alpha_s(r))=U_r(b(\alpha_t(r))).",
        798: r"h_{nj}=N_a(t_n,L+j)\Delta_n,\qquad\theta_{nj}=\frac{\piN_a(t_n,L+j)}{2\barN_j}",
        799: r"X_*=P_x-P_y,\qquad\epsilon=\inf_{b=b^*}\big(\|(jb-X_*)x\|^2+\|(jb-X_*)y\|^2\big).",
        800: r"I_*=(1-r^2)/2,\qquadI_j=I_*-\epsilon/4.",
        801: r"2\langlex,y\rangle=\langleu,y\rangle+\langlex,v\rangle.",
        802: r"d=(\sqrt{b+16g},\sqrt{b+g}),\quadc=(-3\sqrtg,-6\sqrtg),\quadk=(2\sqrtg,\sqrtg).",
        803: r"M=b+(53-24r)g,\qquad\widehatM=b+(53-24\sqrt{1-2I_j})g,",
        804: r"0\leM-\widehatM\le24g\sqrt{\epsilon/2}.",
        805: r"2\ell-Q=(1-r^2)(a-b)-\tfrac12[(1+r^2)a^2+(1-r^2)b^2].",
        806: r"I_j=\frac{1-r^2}{2(1+r^2)}<\frac{1-r^2}{2}=I_*.",
        807: r"X^2+Y^2=1,\quadH(x)Y(x,s)=sX(x,s),\quadH(x)=\frac{X(x,1)}{Y(x,1)}.",
        808: r"(x_z,s_z)=(x+zA,1+zB).",
        809: r"\kappa=H(0)\ge0,\qquad\sqrt{(\kappa+x)^2+s^2}\,(X,Y)=(\kappa+x,s).",
        810: r"w=\int_0^1(Xx'+Ys')\,du.",
        811: r"w_\kappa(q,v)=\sqrt{(\kappa+|q|)^2+v}-\kappa.",
        812: r"J=\mathcalC+\operatorname{cof}H,\qquadq=\operatorname{tr}J,\qquadv=\tfrac65\|J-q\mathbf1/3\|_F^2.",
        813: r"A(a)=i/S(a)-1=(q+a)^2+v,\qquadq=[A(1)-A(-1)]/4.",
        814: r"\begin{aligned}M&=b+(53-24\sqrt{1-2I})g,\\E_\kappa&=\sqrt{(\kappaV+M)^2+V^2v}-\kappaV\geM.\end{aligned}",
        815: r"\tfrac12(A+B)\lew_\kappa(q,v)\leA+B.",
        816: r"\int_{-R}^R\frac{dy}{(1+y^2)^2}=\arctanR+\frac{R}{1+R^2},\qquadE_\kappa(R)=8\piRw_\kappa(1,4/5).",
        817: r"\dotx=F(t,x),\qquadh(x,y)=\sin((x-y)/2),\qquadk_t(x)=F_z(t,x)/2.",
        818: r"\doth=[k_t(x)+k_t(y)]h,\qquade^{-|t-s|}|h_s|\le|h_t|\lee^{|t-s|}|h_s|.",
        819: r"|x(s)-y(s)|<2\pi\\Longleftrightarrow\|x(t)-y(t)|<2\pi.",
        820: r"v(x)=(h(x,a)h(b,c),\h(x,b)h(a,c)),\qquadu(x)=v(x)/\|v(x)\|.",
        821: r"d(x,y)=\begin{cases}\|u(x)-u(y)\|^2/4,&|x-y|<2\pi,\\1,&|x-y|\ge2\pi.\end{cases}",
        822: r"\det(v(x),v(y))=h(x,y)h(a,b)h(b,c)h(a,c).",
        823: r"z_k(t)=2\arctan(ke^{t/2}),\qquadk=1,2.",
        824: r"d(z_1,z_2)=\tfrac12(1-3/\sqrt{10}).",
        825: r"\psi_i=\sqrt{1-d/2}\,Z+\sqrt{d/2}\,e_i,\qquadi=0,1.",
        826: r"S+O=I=F_*(d)=d/2-d^2/8,\qquadM_t=b_t+(29+12d)g_t.",
        827: r"T_P(k)=\sum_{j\gek}P(j),\qquad\lim_{k\to\infty}\sup_nT_{P_n}(k)=0.",
        828: r"(\forallj,\f_n(j)\to0)\quad\Longrightarrow\quadP_n[f_n]\to0.",
        829: r"f_n(j)=\mathbf1_{\{\existsr\lej,\u(r)=n\}}.",
        830: r"T_{Q_n}(m)\leT_{P_n}(k).",
        831: r"\delta_v\to_T\delta_{w_n}.",
        832: r"Q_n[S_n]\toI,\qquadQ_n[O_n]\to0.",
        833: r"0\leQ_n[O_n]\leIT_{P_n}(k).",
        834: r"R(r)=X(r,r)/Y(r,r),\qquadR(1)=R(2).",
        835: r"w_0(q,v)=\sqrt{q^2+v}.",
        836: r"R(r)=1+\kappa/r,\qquad\kappa=2[R(1)-R(2)].",
        837: r"\overlineT_r=\tfrac18\sum_{a,l=\pm1}al\,[I_*/S_T(a,l)-1].",
        838: r"0\lew_0-w_\kappa\le2[R_{\mathrm{obs}}(1)-R_{\mathrm{obs}}(2)].",
        839: r"L=Vq,\qquadA=V^2v,\qquadE=Vw.",
        840: r"\begin{aligned}E&=\sqrt{L^2+A},\qquadE=0\\Longleftrightarrow\J=0,\\\max(|L|,\sqrtA)&\leE\le|L|+\sqrtA.\end{aligned}",
        841: r"B_t(I_s)=b_t+(53-24\sqrt{1-2I_s})g_t.",
        842: r"E_t=\sqrt{B_t(I_s)^2+V_t^2v_t}\geB_t(I_s)>0.",
        843: r"E_t^2-E_s^2=B_t(I_s)^2-B_s(I_s)^2+V_t^2v_t-V_s^2v_s.",
        844: r"\dot\ell_i=h_i\ell_i,\qquad\ell\mapsto(V,\mathcalC,b,g).",
        845: r"n_\pm=(\sqrtp,\pm\sqrt{1-p},0),\qquadp=(1-1/\sqrt5)/2.",
        846: r"E_t^2=B_t(I_s)^2+\tfrac65V_t^2\|\operatorname{dev}(\mathcalC_t+\operatorname{cof}H_t)\|_F^2.",
        847: r"\mathcalE_t=\int_\Omega\sqrt{B_t(I_s(x),x)^2+V_t(x)^2v_t(x)}\,d\mu(x).",
        848: r"\mathcalE_s=\mathcalE_t.",
        849: r"\int_\OmegaV|q|\,d\mu<\infty,\qquad\int_\OmegaV\sqrtv\,d\mu<\infty.",
        850: r"V_s\sqrt{q_s^2+v_s}=V_t\sqrt{q_t^2+v_t}.",
        851: r"c_t=29+12d_t,\quadb=0,\quadg(a)=\mua^k/c_0,\quadV(a)=V_0a^3.",
        852: r"\begin{aligned}\rho&=M/V=3(H^2+K/a^2),\\p&=-\partial_aM/(3V_0a^2)=-2\dotH-3H^2-K/a^2.\end{aligned}",
        853: r"E=\mua^k,\qquadp=-k\rho/3,\qquad\dotE=-p\dotV=kHE.",
        854: r"E(s)=M(s,a(s))=M(t,a(s)).",
        855: r"K=1,\quada=r,\quadV_0=2\pi^2,\quadk=1,\quad\mu=6\pi^2.",
        856: r"G_{\hat\alpha\hat\beta}=\operatorname{diag}(3,-1,-1,-1)/r^2,\quad\rho=3/r^2,\quadp=-1/r^2,\quadE=6\pi^2r.",
        857: r"ds^2=-dt^2+dx^2+dy^2+dz^2,\qquadJ=0,\quadE=0.",
        858: r"u=1+(3-k)t,\qquada=u^{2/(3-k)},\qquadH=2/u.",
        859: r"a=1,\quadH=2,\quadE=12,\qquad\dotE=24k.",
        860: r"\begin{aligned}ds^2&=-9u^4du^2+a^2dx^2+b^2dy^2+c^2dz^2,\\a=b&=u^2,\qquadc=(1-\lambda)u+\lambda(3+u^4)/4.\end{aligned}",
        861: r"M_\lambda(r)=\frac{8(1-\lambda)}{9r}+\frac{\lambda}{3r^2}+\frac{5\lambdar^2}{9}.",
        862: r"\rho=M/V,\quadp_x=p_y=P=-uM'/(4V),\qquadp_z=0.",
        863: r"DM=-2UPV,\qquadU=Da/a=2/(3u^3).",
        864: r"X=VUB=2c'/(9u),\qquadZ=VU^2=4c/(9u^2),\qquad\Delta=X-Z.",
        865: r"G=\operatorname{diag}(\rho,P,P,0),\qquadVJ=\operatorname{diag}(X,X,Z).",
        866: r"VG_{00}=2X+Z=B_u(I_s)=M,\qquadE^2=M^2+\tfrac45\Delta^2.",
        867: r"-(DU+DB+U^2+B^2+UB)=-\frac{uM'}{4V}.",
        868: r"V=1,\quadJ=\operatorname{diag}(2,2,4)/9,\quadM=8/9,\quadE^2=112/135.",
        869: r"\begin{aligned}DM&=4(3\lambda-2)/27,\qquadD\Delta=2(3\lambda+1)/27,\\D(E^2)&=2M\,DM+\tfrac85\DeltaD\Delta=32(9\lambda-7)/405.\end{aligned}",
        870: r"DE=-\frac{2M}{E}\,UPV+\frac{4\Delta}{5E}\,D\Delta.",
        871: r"\begin{aligned}\lambda=2/3\quad&\Longrightarrow\quadDM=0,\quadDE<0,\\\lambda=7/9\quad&\Longrightarrow\quadDM>0,\quadDE=0.\end{aligned}",
        872: r"ds^2=-dt^2+dx^2+d\Omega^2,\qquadt=s+\tfrac12\sins\sinx.",
        873: r"H=\operatorname{diag}(v_x/L^3,0,0),\qquadJ=J_0=\operatorname{diag}(1,0,0),\qquadG(n,n)=1.",
        874: r"n=(T_0+vX)/L,\qquade=(vT_0+X)/L.",
        875: r"E_w(0)=E_w(\pi/2)\quad\Longleftrightarrow\quadw(J_0)=0.",
        876: r"E_w(s)=4\piw(J_0)\ell(s),\qquad\ell(s)=\int_0^{2\pi}L\,dx.",
        877: r"\ell(0)=2\pi,\quad7/8\le\ell(\pi/2)/\ell(0)\le15/16.",
    }
    for n, target in expected.items():
        if (
            tagged.get(n) != target
            if n >= 169
            else tagged.get(n, "").count(target) != 1
        ):
            raise ValueError(f"Incorrect rate transcription in ({n})")


def kasner_table(text: str, log: str) -> None:
    """Compare the printed unit convention and all nine rounded readings."""
    from decimal import Decimal

    section = re.search(r"^### E\.13　[^\n]*\n(.*?)^### E\.14　", text, re.M | re.S)
    if not section:
        raise ValueError("Missing triaxial comparison")
    panel = section[1]
    head = "| $u$ | $E_u(0.01)$ | $E_u(1)$ | $E_u(100)$ |"
    if panel.count(head) != 1 or "$G=1$" not in panel:
        raise ValueError("Changed column times or units in triaxial comparison")
    rows = re.findall(r"^\| (\d+) \| ([\d.]+) \| ([\d.]+) \| ([\d.]+) \|$", panel, re.M)
    true = re.findall(
        r"^  u=(\d+)  E at t=0\.01,1,100  ([\d.]+)  ([\d.]+)  ([\d.]+)$", log, re.M
    )
    if [i for i, *_ in rows] != ["2", "10", "1000"] or len(true) != 3:
        raise ValueError("Missing triaxial comparison row")
    for (u, *values), (v, *source) in zip(rows, true):
        correct = [
            f"{Decimal(x):.6f}" if Decimal(x) >= 10 else f"{Decimal(x):.8f}"
            for x in source
        ]
        if u != v or values != correct:
            raise ValueError(f"Incorrect triaxial readings for u={u}")


def intrinsic_values(text: str, log: str) -> None:
    """Bind one-report examples in F.38, F.51, F.79 and F.93."""
    from decimal import Decimal, localcontext
    from fractions import Fraction as Q

    def section(num: int) -> str:
        found = re.findall(rf"^### F\.{num}　.*?(?=^---$)", text, re.S | re.M)
        if len(found) != 1:
            raise ValueError(f"Missing or ambiguous section F.{num}")
        return found[0]

    def record(label: str) -> Decimal:
        hits = re.findall(rf"^  {re.escape(label)}  (\S+)$", log, re.M)
        if len(hits) != 1:
            raise ValueError(f"Missing or repeated numerical record {label}")
        return Decimal(hits[0])

    def require(num: int, value: str) -> None:
        if "$" + value + "$" not in section(num):
            raise ValueError(f"Numerical mismatch in F.{num}")

    for k in (0, 1):
        radius = record(f"Minimax radius at z=1 eps=0.01 kappa={k}")
        require(38, f"{radius:.6f}")
    target = record("Nested instrument limit")
    approx = record("Outer steps 64, inner steps 3168")
    for val in (target, approx, target - approx):
        require(51, f"{val:.6f}")
    require(51, f"{record('Outer steps 1, inner steps 3'):.5f}")
    for a, b in ((Q(8, 100), 1), (Q(12, 100), Q(1, 2))):
        m = a / (2 * b**3)
        if m not in (Q(4, 100), Q(48, 100)):
            raise ValueError("Wrong corner masses")
    require(79, r"M\in[0.04,0.48]")
    require(79, "0.26")
    require(79, "0.22")
    with localcontext() as ctx:
        ctx.prec = 45
        d = Decimal(5) / 8
        naive = Decimal("0.05") / (d * d.sqrt())
        require(79, f"{naive:.4f}")
        require(79, f"{Decimal('0.48') - naive:.4f}")
        mass = Decimal(1024) / 30375
        for t in ("0.1", "1.0", "10.0"):
            for label in ("Whole dust", "Cubic label scan", "Exterior sphere"):
                observed = record(f"{label} at time {t}")
                if abs(observed - mass) > Decimal("5e-17"):
                    raise ValueError("Numerical dust archive differs from shell mass")
        require(93, f"{mass:.16f}")
    if "34 numerical comparisons at 70 digits, scaled tolerance 1e-40." not in log:
        raise ValueError("Wrong intrinsic numerical comparison summary")


def reaction_values(text: str, log: str) -> None:
    """Reconcile both event columns, the threshold and the mass readings."""
    from decimal import Decimal, localcontext

    def section(num: int) -> str:
        found = re.findall(
            rf"^### G\.{num}　.*?(?=^### G\.|^---$|\Z)", text, re.S | re.M
        )
        if len(found) != 1:
            raise ValueError(f"Expected a single section G.{num}")
        return found[0]

    if (
        supplement_counts(log) != (37, 481)
        or log.count("57 numerical comparisons at 75 digits, scaled tolerance 1e-40.")
        != 1
    ):
        raise ValueError("Wrong backreaction run totals")

    signed = re.findall(
        r"^   (axial[+-]|tilted[+-]) +E ([0-9.]+) +event statistic ([0-9.]+)$",
        log,
        re.M,
    )
    printed = re.findall(
        r"^\| ([^|]+?) \| ([0-9]+\.[0-9]{8}) \| ([0-9]+\.[0-9]{8}) \|$",
        section(20),
        re.M,
    )
    if [k[0] for k in signed] != ["axial+", "axial-", "tilted+", "tilted-"]:
        raise ValueError("Expected the four branches in the numerical record")
    if [k[0] for k in printed] not in (
        ["轴向正", "轴向负", "倾斜正", "倾斜负"],
        ["Axial +", "Axial −", "Tilted +", "Tilted −"],
    ):
        raise ValueError("Missing or reordered measured events")

    with localcontext() as ctx:
        ctx.prec = 55
        for (_, e, value), (_, a, b) in zip(signed, printed, strict=True):
            if f"{Decimal(e):.8f}" != a or f"{Decimal(value):.8f}" != b:
                raise ValueError("Rounded event value in G.20")
            root = Decimal(5).sqrt()
            test = ((Decimal(e) - 9 / root) * 1000 + 4 * root) ** 2
            if abs(test - Decimal(value)) > Decimal("2e-13"):
                raise ValueError("Inconsistent energy and event statistic")
        if not all((Decimal(v) > 1) == n.startswith("tilted") for n, e, v in signed):
            raise ValueError("Event ordering")
        if "t=10^{-3}" not in section(20) or "Z_t>1" not in section(19):
            raise ValueError("Missing observation time or threshold")

        binding = re.findall(r"^   binding at R=0\.5 ([0-9.]+)$", log, re.M)
        if len(binding) != 1 or f"{Decimal(binding[0]):.6f}" not in section(44):
            raise ValueError("Rounded binding gap in G.44")
        mass = re.findall(r"^   polarization ([-.0-9]+) mass ([.0-9]+)$", log, re.M)
        if [a for a, b in mass] != ["-0.5", "0.0", "0.5"]:
            raise ValueError("Missing cloud reading")
        for a, b in mass:
            if abs((Decimal(a) + 2) * 1024 / 30375 - Decimal(b)) > Decimal("1e-18"):
                raise ValueError("Cloud mass at the wrong polarization")
        if ",".join(f"{Decimal(b):.6f}" for a, b in mass) not in section(46):
            raise ValueError("Rounded cloud readings in G.46")

        results = re.findall(
            r"^   a ([.0-9]+) a0-a ([.0-9e-]+) E1/E0 at equal radius ([.0-9]+) half-gap ([.0-9e-]+)$",
            log,
            re.M,
        )
        if [row[0] for row in results] != ["1.04", "1.1", "1.12", "1.24", "1.5"]:
            raise ValueError("Missing sector sample or repeated radius")
        for radius, offset, ratio, half in results:
            a = Decimal(radius)
            b = (-1 / (a - 1)).exp()
            pin = Decimal("3.141592653589793238462643383279502884197169399375")
            if (
                abs(Decimal(ratio) - (1 - b / 5)) > Decimal("1e-15")
                or abs(Decimal(half) / (pin**2 * a * b / 5) - 1) > Decimal("1e-9")
                or Decimal(offset) <= 0
            ):
                raise ValueError("Inconsistent sector levels, radii or error bound")
        shown = section(64)
        if (
            "a=1.12,1.24" not in shown
            or ",".join(f"{Decimal(row[3]):.8f}" for row in results[2:4]) not in shown
        ):
            raise ValueError("Rounded error ceilings in G.64")


def compare(
    zh: str,
    en: str,
    index_zh: str,
    index_en: str,
    typeset: tuple[str, str] | None = None,
) -> EditionStats:
    nrows, allowed = paired_index(index_zh, index_en)
    for doc in (zh, en):
        check_fragments(doc)
        if re.findall(r"\\tag\{(\d+)\}", doc) != TAGS or numbered_labels(doc) != CLAIMS:
            raise ValueError("Incorrect equation or statement numbering")
        if re.findall(r"!\[.*?\]\(figures/([\w-]+)\.svg\)", doc) != list(FIGURES):
            raise ValueError("Missing or reordered figure")
        if re.findall(r"!\[.*?\]\(verification/control-([\w-]+)\.svg\)", doc) != list(CONTROL_FIGURES):
            raise ValueError("Missing or reordered controller figure")
        if re.findall(r"!\[.*?\]\(verification/((?:network|calibration)-[\w-]+)\.svg\)", doc) != list(CIRCUIT_FIGURES):
            raise ValueError("Missing or reordered circuit figure")
    if printed_counts(zh) != printed_counts(en):
        raise ValueError("Different verification counts in Appendix C")
    if appendix(zh) != appendix(en):
        raise ValueError("Different appendix values")
    pages = [d.strip().split("\n\n---\n\n") for d in (zh, en)]
    if len(pages[0]) != 480 or len(pages[1]) != 480:
        raise ValueError("Expected 480 aligned text sections in each edition")
    destinations = controller_targets()
    controller_urls = set(destinations.values())
    additions = circuit_targets()
    circuit_urls = set(additions.values())
    inline = displays = 0
    urls = []
    for at, (left, right) in enumerate(zip(*pages), 1):
        headings = [
            re.findall(r"^#{2,3} ((?:[A-J]|\d+)(?:\.\d+)*)　", s, re.M)
            for s in (left, right)
        ]
        if headings[0] != headings[1]:
            raise ValueError(f"Numbered headings differ in section {at}")
        a, b = (FORMULA.findall(s) for s in (left, right))
        if a != b or any("$" in FORMULA.sub("", s) for s in (left, right)):
            raise ValueError(
                f"Mathematical expressions differ or have unmatched delimiters in section {at}"
            )
        d = sum(item.startswith("$$") for item in a)
        displays += d
        inline += len(a) - d
        extra = controller_urls if 407 <= at <= 422 else None
        if 423 <= at <= 470:
            extra = circuit_urls
        paths = [source_locations(s, allowed, extra) for s in (left, right)]
        if extra is circuit_urls:
            for page, links in zip((left, right), paths, strict=True):
                check_circuit_page(at - 422, page, links, additions)
        if extra is controller_urls:
            for page, links in zip((left, right), paths, strict=True):
                check_control_page(at - 406, page, links, destinations)
        if paths[0] != paths[1]:
            raise ValueError(f"Different paper proof references in section {at}")
        urls.extend(paths[0])
    if (inline, displays, len(urls), len(set(urls))) != (4477, 1106, 1520, 1310):
        raise ValueError("Unexpected v5.5 formula or proof-reference inventory")
    check_cycle(zh)
    check_cycle(en)
    check_rates(zh)
    check_rates(en)
    log = (ROOT / "KASNER.txt").read_text("utf-8")
    for article in (zh, en):
        kasner_table(article, log)
        intrinsic_values(article, (ROOT / "INTRINSIC.txt").read_text("utf-8"))
        reaction_values(article, (ROOT / "REACTION.txt").read_text("utf-8"))
    check_end_signs(zh, False)
    check_end_signs(en, True)
    trace = (ROOT / "PATHS.txt").read_text("utf-8")
    for article in (zh, en):
        check_run_links(article, trace, "Markdown")
    if typeset is not None:
        for typ in typeset:
            check_fragments(typ)
            typst_check(typ, urls)
            check_run_links(typ, trace, "Typst")
    return EditionStats(inline, displays, len(urls), len(set(urls)), nrows)


def check_editions(root: Path = ROOT) -> EditionStats:
    def read(name: str) -> str:
        return (root / name).read_text("utf-8")

    return compare(
        read("../paper.md"),
        read("../paper.en.md"),
        read("PROOFS.md"),
        read("PROOFS.en.md"),
        (read("../paper.typ"), read("../paper.en.typ")),
    )


if __name__ == "__main__":
    print(check_editions())
