"""Check the clock comparison, sampling and calibration supplement.

Use --lean to elaborate all 97 supplement files, check every named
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
import re
import tempfile

import check_network as control
from check_channel import (
    HERE, FORMAL, PROJECT, ProofPlan, check_axioms as strict_axioms, digest, inventory,
    lean_call, paths, require, routes, term_graph,
)
from calibration_cases import calculations


def check_axioms(names, result):
    """Join only Lean's comma-wrapped entries. Validate every list as before."""
    joined = re.sub(r",\r?\n[ \t]+(?=[A-Za-z])", ", ", result)
    strict_axioms(names, joined)


NS = PROJECT + "Controller."
ARCHIVE = control.ARCHIVE
SOURCES = """PhaseChord ChordDetector ReferenceMotion ClosingClocks WeightedMarker ClockCode
DoublingTest ClockTerminal SectionWork ClockEnergy ClockRulers ClockBulk
BulkLaw VirtualPressure PowerFlow RoundCell ClosedStandards ExpansionWork
ExpansionSigns DetectorTails DetectorTest CausalScan ClockScanner PhysicalReception
GraphClock ProductGravity GraphStrain GraphLength LeafTotals BiaxialMetric
BiaxialBand BiaxialField BiaxialWork BiaxialSigns DoubleQubit CalibratedWork
FrameTensor ProductConnection TensorReading""".split()

# A complete public theorem inventory, recorded separately from dependencies.
FILES = {
    "PhaseChord": (11, "49b0e0e8d4df7fd3efceb2640e96931cf320b1f929a748446523a405da74cad7"),
    "ChordDetector": (14, "38d6b3d7e5d0c6e54c450e89d420368c345166ae9b5a2818069529c5995b71c3"),
    "ReferenceMotion": (10, "4399f6892a03d5e862fa91d23a57af39750476d14be3adaf9e9ca7cd34d76b31"),
    "ClosingClocks": (12, "b98c55d424acebbe268ddb421b31ff4a26f4629b186b16807c634d4938e3a63f"),
    "WeightedMarker": (8, "1804662a55060c88c31546fce4f0d3bde58b01aae5e6a0d2b0ac926e02fe5177"),
    "ClockCode": (10, "00ee4fd73993acef65dd579eda7703100c532a66db6c5450b037beb339cba9b6"),
    "DoublingTest": (9, "4419847e183151d9df2eae6dc6c8f35c9f3eb28c0021cf6455d741d37acb17c5"),
    "ClockTerminal": (4, "320eed0977b805f14a25aafb71a38820c4e0bba0158bf1ced6b6ed509ae97100"),
    "SectionWork": (8, "6cedf9736bdecb09c8f1ef0073c1966ce77a5b32b522cf4a5407abf825da8d48"),
    "ClockEnergy": (8, "68217aea56fd72123e29b5eff3ea764e6297f0c4e8a51881178d93d8ec430d33"),
    "ClockRulers": (6, "35e481b94a98d5cf732f54c443e9cb2aa02565fccb47c444cf031a79fdd8a6bf"),
    "ClockBulk": (8, "f8978cd217433bff50d08c862a8dc4892a5e7eb8e923fea043f0d38b04150c36"),
    "BulkLaw": (5, "6171c666695356749b1ce2f05e0225b91d24b334db5d96a4ae27a6ade72e33ce"),
    "VirtualPressure": (7, "ee6030dfe8c7c622f6a5224ee4e9429c9a16113c2c6b85c836a78cbce030d9ef"),
    "PowerFlow": (13, "d0560e1c7c659cdd44aafc84f605b5e5ebfee807a9458f6c05928cdf95c5e935"),
    "RoundCell": (8, "10cb7b1f8acf8133e4acd9c8b56de576eff7ea3d02fd6ee3cfd623c5f930ca9b"),
    "ClosedStandards": (8, "89acaada8085381dbeda4ba3764fb187bf1424b0da543d2942d0f2b48b1393a6"),
    "ExpansionWork": (7, "ed61242ae8168bd8fae77ca26267a6005498610d43bb69510d5af8103fdaf787"),
    "ExpansionSigns": (8, "b70717b20bd7b336dd430c0f34039814ce172ab04f67d10740a792ecf9fdd2d3"),
    "DetectorTails": (9, "48d6c96f5786cd92792d8e0df6cc7965ad69f5a331994d6dd38d8a35d7a889c7"),
    "DetectorTest": (4, "32c1fc147c16b08e24b027b8532cefe343e0d88a3d18bd9f6d073c3bdb1b3399"),
    "CausalScan": (5, "9e4c2af8e998a44c1b5e3bc47a83cdd0113e4c565c808e28498e668b5887d00a"),
    "ClockScanner": (10, "e307ea0ea2a0311c0957edf0c7831176843dc7f256176eb5aa3ea36c8fd12463"),
    "PhysicalReception": (5, "ed295eeaae002029a49c963e27c6d5757afce672374928c8c1db962f9820568d"),
    "GraphClock": (12, "f30126107a1411846f1e605ad84eccc6cd8b21ee2bc9c0846977d9c654530a3b"),
    "ProductGravity": (6, "4d2575a438c004e5837fda12bb3e0a0669140a025a91073bb79918a721098c0b"),
    "GraphStrain": (7, "920f9f35da6e3dbe5b1e804de74719766166d0d331237a194462312b4b8a5830"),
    "GraphLength": (10, "58715fb91b1f25c67d4fe56fb819c5300690a5041f8ea2faa8020ae8643926d0"),
    "LeafTotals": (8, "9f062115b69d828eec062a25fe917cf4450897b28f5d37a71f03d3bfb12d4952"),
    "BiaxialMetric": (12, "6b1d57dd9538d3a0097fdfdc5838a843f5df950b7846f79e31108a946c2614bd"),
    "BiaxialBand": (9, "23e823f530e320be21d2f054893b90d6995f55774800b84ea1927ef53ab17630"),
    "BiaxialField": (9, "fdad766a3007a65df07c2ab3990c536112c4460f8f6537354a891aaedcdeb32c"),
    "BiaxialWork": (9, "5a8265bd74d6058c8aea7e6cc5c55a79c216dccae8760679b2bad904c871aff2"),
    "BiaxialSigns": (6, "ea6d82bfcfb0837a0ab9fd2d4d3f3f35119c797e1af38381c009294b10d4e876"),
    "DoubleQubit": (7, "685712f25d970fe5d08508a66906c73ce7a8f6ac08d6b980fbddafc6dea41f06"),
    "CalibratedWork": (5, "d4a39e665659ae4bae1c9a87967a3723d97598a494ef05c059776b66e1f55f20"),
    "FrameTensor": (8, "e2609a9a2bbd326baa5841df8dd54b18d21d9b0c06a4ddd7d00ddafee38f916b"),
    "ProductConnection": (4, "bc3d20d7485911bfb874c2b8b5bfb36a0e33128e230b20c59192d605b559234f"),
    "TensorReading": (4, "80b315f9f80010f28ddd3cbc0aa463c6887dfed7262b558cd1c5ac40badc2d80"),
}

# The list includes every maximal named result as well as the critical
# intermediate steps selected below. Dependency discovery follows kernel
# terms, including types and generated declarations.
ROOTS = """
Calibration.persistent Calibration.nearby Calibration.antisymmetry
Calibration.Reference.symmetry Calibration.Reference.separates Calibration.Reference.stable
Calibration.Standards.conserved Calibration.Standards.entire Calibration.Standards.physical
Calibration.Closing.obstruction Calibration.Closing.instability
Calibration.PairSource.accessible Calibration.modulus Calibration.Trial.identifies
Calibration.Trial.conserved Calibration.Trial.transfer Calibration.Trial.same_spectrum
Calibration.Scale.all_scales Calibration.Scale.absolute Calibration.Scale.unique
Calibration.Trial.intact Calibration.Trial.spatial Calibration.Patch.silent
Calibration.Trial.transports Calibration.Trial.universal Calibration.Trial.law
Calibration.Trial.recovered Calibration.Trial.change_sq Calibration.Frame.intrinsic
Calibration.Frame.static Calibration.Patch.exists_one Calibration.Patch.finite
Calibration.Patch.zero Calibration.Frame.control Calibration.Standards.complete
Calibration.Standards.forecast Calibration.Frame.predict Calibration.Frame.conserved
Calibration.Trial.standardizes Calibration.Trial.pressure_value
Calibration.Expansion.Index.expanding Calibration.Round.energy Calibration.Closed.conserved
Calibration.Closed.vacuum Calibration.Closed.unmarked Calibration.Round.mechanical
Calibration.Expansion.Index.field Calibration.Expansion.Index.dominant
Calibration.Expansion.visible Calibration.Expansion.three Calibration.Expansion.impossible
Calibration.Sampling.Detector.const Calibration.Sampling.criterion
Calibration.Sampling.equivalent Calibration.Trial.tail_bound Calibration.Trial.retained
Calibration.Trial.from_one Calibration.Trial.precision Calibration.Trial.escapes
Calibration.Trial.impossible_flash Calibration.Tilt.spatial Calibration.Tilt.global
Calibration.Tilt.periodic Calibration.Tilt.projection Calibration.Tilt.bending
Calibration.Tilt.differs Calibration.Tilt.work Calibration.Tilt.obstruction
Calibration.Tilt.all_zero Calibration.Tilt.unique Calibration.Tilt.discrepancy
Calibration.Tilt.compensated Calibration.Biaxial.Mix.einstein Calibration.Biaxial.Mix.actual
Calibration.Biaxial.Mix.pressure_work Calibration.Biaxial.Mix.faithful
Calibration.Biaxial.independent Calibration.Biaxial.no_formula Calibration.Pilot.read
Calibration.Pilot.test Calibration.Pilot.possible Calibration.Pilot.rejects
Calibration.Pilot.residual Calibration.Pilot.one_trial Calibration.Pilot.source
Calibration.Pilot.static Calibration.Tensor.components Calibration.Tensor.static
Calibration.Tensor.expanding Calibration.Tensor.shearing Calibration.Tensor.gravity
Calibration.Tensor.projection Calibration.Tensor.separated Calibration.Tensor.realized
Calibration.Tensor.fails Calibration.Tensor.calibrated Calibration.Tensor.fixed_radius
""".split()


def local(s):
    return ["Controller." + x for x in s.split()]


# These are required transitive ancestors, with no mandated intermediate
# numbering. The complete list of named internal pairs is hashed as well.
CHAINS = {
    "Calibration.persistent": "Calibration.bound Calibration.change Calibration.identity "
        "Calibration.harmonic Calibration.rate_bound Calibration.small Calibration.local_slope",
    "Calibration.nearby": "Calibration.ordered Calibration.turns Calibration.harmonic",
    "Calibration.Reference.stable": "Calibration.Reference.spin Calibration.Reference.live",
    "Calibration.Reference.separates": "Calibration.Reference.zero Calibration.Reference.area "
        "Calibration.square",
    "Calibration.Standards.conserved": "Calibration.Standards.outputs "
        "Calibration.Standards.first_arm Calibration.Standards.second_arm Calibration.normalized "
        "Calibration.change Calibration.identity Calibration.harmonic Calibration.nearby "
        "Calibration.ordered Calibration.turns",
    "Calibration.Standards.entire": "Calibration.Standards.local_comparison "
        "Calibration.Standards.conserved",
    "Calibration.Standards.physical": "Calibration.Reference.separates Calibration.Reference.zero",
    "Calibration.Closing.obstruction": "Calibration.Closing.closer "
        "Calibration.Closing.approaching",
    "Calibration.Closing.instability": "Calibration.Closing.comparison "
        "Calibration.Closing.approaching Calibration.Standards.detectable "
        "Calibration.Standards.conserved Calibration.Closing.separate",
    "Calibration.PairSource.accessible": "Calibration.PairSource.column",
    "Calibration.Trial.identifies": "Calibration.Trial.observed Calibration.Standards.detectable "
        "Calibration.Standards.equal Calibration.nonnegative Calibration.PairSource.information",
    "Calibration.Trial.conserved": "Calibration.Trial.observed Calibration.Standards.conserved "
        "Calibration.normalized Calibration.change Calibration.nearby "
        "Calibration.PairSource.information Calibration.fraction",
    "Calibration.Trial.transfer": "Calibration.Trial.conserved Calibration.Trial.observed "
        "Calibration.Standards.conserved",
    "Calibration.Scale.all_scales": "Calibration.Scale.selects Calibration.Scale.offset "
        "Calibration.Scale.measured",
    "Calibration.Scale.absolute": "Calibration.Scale.selects Calibration.Scale.offset",
    "Calibration.Trial.intact": "Calibration.Trial.receives Calibration.PairSource.accessible "
        "Calibration.PairSource.information",
    "Calibration.Trial.spatial": "Calibration.Trial.factors Calibration.Trial.intact",
    "Calibration.Patch.silent": "Calibration.Patch.square Calibration.Patch.dominates "
        "Calibration.Patch.value Calibration.Scale.absolute",
    "Calibration.Trial.transports": "Calibration.Trial.transfer Calibration.Trial.conserved "
        "Calibration.Trial.signal Calibration.Trial.intact",
    "Calibration.Trial.universal": "Calibration.Trial.conserved Calibration.Trial.intact",
    "Calibration.Trial.law": "Calibration.Trial.transports Calibration.Trial.transfer "
        "Calibration.Trial.conserved Calibration.Patch.value Calibration.Patch.scaling "
        "Calibration.Scale.absolute Calibration.Trial.intact",
    "Calibration.Trial.recovered": "Calibration.Trial.strict Calibration.Trial.law "
        "Calibration.Patch.dominates Calibration.Patch.square",
    "Calibration.Trial.change_sq": "Calibration.Trial.recovered Calibration.Trial.transports "
        "Calibration.Scale.absolute",
    "Calibration.Frame.static": "Calibration.Frame.fixed Calibration.Frame.rest "
        "Calibration.Frame.directional Calibration.Trial.law Calibration.Trial.transfer "
        "Calibration.Trial.conserved Calibration.Standards.conserved Calibration.Scale.absolute",
    "Calibration.Patch.finite": "Calibration.Patch.bounds Calibration.Patch.charged "
        "Calibration.Patch.value",
    "Calibration.Patch.zero": "Calibration.Patch.silent Calibration.Patch.measurable",
    "Calibration.Frame.control": "Calibration.Frame.geometric Calibration.Frame.fixed "
        "Calibration.Frame.rest Calibration.Patch.charged",
    "Calibration.Standards.complete": "Calibration.Standards.measured "
        "Calibration.Standards.physical Calibration.Reference.separates Calibration.Trial.intact",
    "Calibration.Standards.forecast": "Calibration.Standards.measured Calibration.Trial.law "
        "Calibration.Trial.transfer Calibration.Standards.conserved",
    "Calibration.Frame.predict": "Calibration.Frame.directional Calibration.Trial.law "
        "Calibration.Trial.conserved Calibration.Patch.charged",
    "Calibration.Frame.conserved": "Calibration.Frame.static Calibration.Frame.directional "
        "Calibration.Frame.fixed Calibration.Frame.rest Calibration.Trial.conserved "
        "Calibration.Trial.transfer Calibration.Trial.transports Calibration.Trial.law "
        "Calibration.Scale.absolute",
    "Calibration.Trial.standardizes": "Calibration.Trial.transports Calibration.Trial.conserved",
    "Calibration.Trial.pressure_value": "Calibration.Trial.line_response "
        "Calibration.Trial.calibrated Calibration.Trial.standardizes",
    "Calibration.Round.energy": "Calibration.Round.match_field Calibration.Round.shape "
        "Calibration.Round.velocity Calibration.Trial.law Calibration.Trial.calibrated "
        "Calibration.Scale.absolute",
    "Calibration.Closed.conserved": "Calibration.Frame.static Calibration.Closed.energy "
        "Calibration.Closed.field Calibration.Round.energy Calibration.Trial.pressure_value",
    "Calibration.Closed.vacuum": "Calibration.Patch.silent Calibration.Closed.flat "
        "Calibration.Patch.unique",
    "Calibration.Round.mechanical": "Calibration.Round.nearby Calibration.Round.energy "
        "Calibration.Trial.trial_work Calibration.Round.expansion",
    "Calibration.Expansion.Index.field": "Calibration.Expansion.Index.accel "
        "Calibration.Expansion.Index.material Calibration.Expansion.Index.normal "
        "Calibration.Trial.pressure_value",
    "Calibration.Expansion.three": "Calibration.Expansion.Index.slope Calibration.Round.growth "
        "Calibration.Round.nearby Calibration.Expansion.Index.field "
        "Calibration.Expansion.Index.accepted",
    "Calibration.Expansion.impossible": "Calibration.Expansion.Index.common_signal "
        "Calibration.Expansion.Index.common_band Calibration.Expansion.Index.equal_data "
        "Calibration.Expansion.three Calibration.Trial.universal",
    "Calibration.Sampling.criterion": "Calibration.Sampling.stable Calibration.Sampling.necessary "
        "Calibration.Sampling.Detector.normal Calibration.Sampling.Detector.truncate",
    "Calibration.Sampling.equivalent": "Calibration.Sampling.transport "
        "Calibration.Sampling.uniform Calibration.Sampling.stable Calibration.Sampling.necessary "
        "Calibration.Sampling.lost Calibration.Sampling.atomic",
    "Calibration.Trial.tail_bound": "Calibration.Trial.interval Calibration.Trial.off "
        "Calibration.Trial.limited",
    "Calibration.Trial.retained": "Calibration.Trial.secure Calibration.Sampling.equivalent "
        "Calibration.Trial.quiet Calibration.Trial.limited Calibration.Trial.balance_scan",
    "Calibration.Trial.precision": "Calibration.Sampling.uniform Calibration.Trial.tail_bound "
        "Calibration.Trial.secure",
    "Calibration.Trial.escapes": "Calibration.Sampling.lost Calibration.Sampling.transport "
        "Calibration.Trial.secure",
    "Calibration.Tilt.global": "Calibration.Tilt.future Calibration.Tilt.clock "
        "Calibration.Tilt.small",
    "Calibration.Tilt.projection": "Calibration.Tilt.ortho Calibration.Tilt.stress "
        "Calibration.Tilt.trace",
    "Calibration.Tilt.bending": "Calibration.Tilt.slope_change Calibration.Tilt.length",
    "Calibration.Tilt.work": "Calibration.Tilt.gauss Calibration.Tilt.flat_compound "
        "Calibration.Tilt.unit Calibration.Patch.value",
    "Calibration.Tilt.obstruction": "Calibration.Tilt.factor Calibration.Tilt.less "
        "Calibration.Tilt.later Calibration.Tilt.range Calibration.Tilt.total "
        "Calibration.Tilt.derivative",
    "Calibration.Tilt.discrepancy": "Calibration.Tilt.read Calibration.Tilt.work "
        "Calibration.Tilt.later Calibration.Tilt.nonzero Calibration.Tilt.less "
        "Calibration.Patch.value",
    "Calibration.Tilt.compensated": "Calibration.Tilt.stress Calibration.Tilt.length",
    "Calibration.Biaxial.Mix.einstein": "Calibration.Biaxial.Mix.constraint "
        "Calibration.Biaxial.Mix.transverse Calibration.Biaxial.Mix.longitudinal_pressure "
        "Calibration.Biaxial.Mix.acceleration Calibration.Biaxial.Mix.measured "
        "Calibration.Biaxial.Mix.spectrum",
    "Calibration.Biaxial.Mix.actual": "Calibration.Biaxial.Mix.earlier "
        "Calibration.Biaxial.Mix.normal Calibration.Biaxial.Mix.deviation "
        "Calibration.Biaxial.Mix.einstein Calibration.Trial.law",
    "Calibration.Biaxial.Mix.faithful": "Calibration.Biaxial.Mix.actual "
        "Calibration.Biaxial.Mix.displacement Calibration.Trial.signal Calibration.Trial.at_rest",
    "Calibration.Biaxial.independent": "Calibration.Biaxial.speeds "
        "Calibration.Biaxial.Mix.response Calibration.Biaxial.Mix.slope_work "
        "Calibration.Biaxial.Mix.rate",
    "Calibration.Biaxial.no_formula": "Calibration.Biaxial.Mix.matched Calibration.Biaxial.speeds "
        "Calibration.Biaxial.Mix.slope_work",
    "Calibration.Pilot.read": "Calibration.Pilot.live Calibration.Pilot.actual "
        "Calibration.Trial.signal Calibration.Standards.detectable",
    "Calibration.Pilot.test": "Calibration.Pilot.read Calibration.Pilot.actual",
    "Calibration.Pilot.residual": "Calibration.Pilot.bias Calibration.Scale.offset "
        "Calibration.Patch.drift Calibration.Scale.uniform",
    "Calibration.Pilot.one_trial": "Calibration.Pilot.calibrated Calibration.Pilot.test "
        "Calibration.Pilot.read Calibration.Trial.law Calibration.Trial.transports "
        "Calibration.Trial.transfer Calibration.Trial.conserved Calibration.Scale.absolute",
    "Calibration.Pilot.source": "Calibration.Standards.forecast Calibration.Standards.measured "
        "Calibration.Pilot.test Calibration.Trial.law Calibration.Trial.conserved",
    "Calibration.Pilot.static": "Calibration.Pilot.test Calibration.Pilot.read "
        "Calibration.Frame.static Calibration.Frame.directional Calibration.Frame.fixed "
        "Calibration.Frame.rest Calibration.Trial.law Calibration.Trial.transports "
        "Calibration.Trial.conserved Calibration.Standards.outputs Calibration.Scale.absolute "
        "Calibration.Trial.intact",
    "Calibration.Tensor.static": "Calibration.Tensor.round Calibration.Closed.field "
        "Calibration.Trial.pressure_value",
    "Calibration.Tensor.expanding": "Calibration.Tensor.isotropic Calibration.Tensor.flat "
        "Calibration.Tensor.components Calibration.Expansion.Index.field",
    "Calibration.Tensor.shearing": "Calibration.Tensor.flat Calibration.Biaxial.Mix.einstein",
    "Calibration.Tensor.projection": "Calibration.Tensor.archived Calibration.Tilt.gauss "
        "Calibration.Tilt.density",
    "Calibration.Tensor.separated": "Calibration.Tensor.angular Calibration.Tilt.obstruction",
    "Calibration.Tensor.realized": "Calibration.Tensor.shearing Calibration.Biaxial.Mix.dominant "
        "Calibration.Biaxial.Mix.actual Calibration.Biaxial.velocity "
        "Calibration.Biaxial.Mix.longitudinal",
    "Calibration.Tensor.fails": "Calibration.Tensor.realized Calibration.Biaxial.no_formula "
        "Calibration.Biaxial.Mix.einstein Calibration.Biaxial.Mix.actual Calibration.Trial.law",
    "Calibration.Tensor.calibrated": "Calibration.Tensor.realized Calibration.Trial.recovered "
        "Calibration.Biaxial.Mix.deviation Calibration.Biaxial.Mix.measured",
    "Calibration.Tensor.fixed_radius": "Calibration.Tensor.static Calibration.Closed.conserved "
        "Calibration.Frame.static Calibration.Trial.conserved",
}

NEED = {
    "Calibration.persistent": ["Controller.Moving.Drive.shift", "Controller.Moving.Drive.small",
        "Controller.Moving.Drive.diff"],
    "Calibration.Standards.conserved": ["Controller.Moving.Drive.same",
        "Controller.Moving.Drive.bound", "Controller.Moving.Port.phase"],
    "Calibration.Standards.entire": ["Controller.Moving.Carriers.identifies",
        "Controller.Moving.LineField.local_phase"],
    "Calibration.Standards.physical": ["Controller.Moving.Carriers.all_times",
        "Controller.Moving.Carriers.velocity"],
    "Calibration.PairSource.accessible": ["Controller.Network.Port.implement",
        "Controller.Lattice.projection"],
    "Calibration.Trial.transfer": ["Controller.Tag.Reading.prediction",
        "Controller.Tag.Reading.sum"],
    "Calibration.Trial.intact": ["Controller.Moving.Hybrid.Meter.counts",
        "Controller.Network.Port.iff_value"],
    "Calibration.Trial.spatial": ["Controller.Lattice.flash_limit",
        "Controller.Lattice.each_cell", "Controller.Moving.Instrument.setting"],
    "Calibration.Scale.absolute": ["Controller.Force.Needle.absolute",
        "Controller.Force.Needle.vector"],
    "Calibration.Frame.conserved": ["Controller.Moving.Hybrid.Meter.counts",
        "Controller.Tag.Reading.prediction", "Controller.Force.Needle.absolute"],
    "Calibration.Frame.control": ["Controller.Force.Needle.absolute"],
    "Calibration.Standards.forecast": ["Controller.Moving.Carriers.identifies",
        "Controller.Moving.LineField.local_phase", "Controller.Network.Port.iff_value"],
    "Calibration.Sampling.equivalent": ["Controller.Network.Layout.coverage",
        "Controller.Network.Layout.finite_ball"],
    "Calibration.Trial.retained": ["Controller.Moving.Rig.isolated",
        "Controller.Moving.Rods.secure", "Controller.Lattice.quiet"],
    "Calibration.Trial.precision": ["Controller.Network.Layout.finite_ball",
        "Controller.Moving.Rods.secure"],
    "Calibration.Tilt.work": ["Controller.Moving.Reading.spread_value"],
    "Calibration.Pilot.test": ["Controller.Force.Qubit.observed",
        "Controller.Moving.Hybrid.Meter.counts"],
    "Calibration.Pilot.one_trial": ["Controller.Force.Assay.unchanged",
        "Controller.Force.Qubit.observed", "Controller.Force.Needle.absolute"],
    "Calibration.Pilot.source": ["Controller.Moving.LineField.local_phase",
        "Controller.Moving.Carriers.identifies", "Controller.Moving.Drive.same"],
    "Calibration.Pilot.static": ["Controller.Force.Assay.unchanged",
        "Controller.Force.Qubit.observed", "Controller.Moving.Hybrid.Meter.counts",
        "Controller.Tag.Reading.prediction", "Controller.Force.Needle.absolute"],
    "Calibration.Tensor.components": ["Directional.Berger.tensor"],
    "Calibration.Tensor.gravity": ["Directional.Berger.sectionals"],
    "Calibration.Tensor.projection": ["Intrinsic.Spherical.Jet.tensor"],
    "Calibration.Tensor.separated": ["Intrinsic.Spherical.Jet.sectional"],
    "Calibration.Tensor.fails": ["Directional.Berger.tensor", "Controller.Force.Needle.absolute",
        "Controller.Moving.Hybrid.Meter.counts"],
    "Calibration.Tensor.fixed_radius": ["Directional.Berger.tensor",
        "Controller.Tag.Reading.prediction"],
}

def names(s):
    return ["Controller.Calibration." + k for k in s.split()]


def keys(s):
    return ["Calibration." + k for k in s.split()]


# Assumptions and actual tests must not import subsequent conclusions.
NO_WORK = names("""
    Scale.selects Scale.absolute Scale.uniform Patch.amount Patch.value Patch.silent
    Trial.law Trial.recovered Trial.change_sq Frame.static Frame.control
    Frame.directional Frame.predict Frame.conserved Patch.finite Patch.zero
    Round.energy Round.mechanical Round.growth Closed.energy Closed.conserved
    Expansion.three Expansion.impossible Biaxial.Mix.actual Biaxial.Mix.rate
    Biaxial.speeds Biaxial.no_formula Tilt.read Tilt.obstruction Tilt.discrepancy
    Pilot.test Pilot.one_trial Pilot.static Pilot.source
""") + local("Force.Needle.absolute Force.Dynamic.relation Moving.Hybrid.Meter.actual")
NO_DYNAMICS = names("""
    Standards.outputs Standards.conserved Standards.physical Trial.conserved
    Trial.transfer Trial.transports Trial.universal Trial.standardizes Trial.intact
    Sampling.stable Sampling.necessary Sampling.equivalent Trial.retained Trial.escapes
""")
NO_SIGNAL = names("""
    Trial.source Trial.measure Trial.normal Trial.spectroscopy Trial.transfer
    Trial.conserved Trial.transports Trial.law Frame.coupled Frame.static
    Frame.conserved Frame.predict Pilot.passes Pilot.live Pilot.actual
""")
NO_CONTROL = names("Frame.control Frame.geometric") + local(
    "Moving.Hybrid.Survey.static Moving.Reading.static Force.Plate.static"
)
EXCLUDE = {
    **{n: NO_WORK + NO_DYNAMICS for n in keys("""
       slope chord rate Reference Reference.dark Reference.read Standards
       Standards.contrast Standards.reading Standards.prepare Closing.drive
       PairSource.input encode response Trial Trial.r Trial.preparation
       Trial.sample Trial.amount Trial.terminal Trial.measure Trial.source
       Trial.normal Scale.ratio Scale.doubles Patch Patch.J Patch.load Patch.v
       Patch.reads Patch.bill Patch.regular Frame Frame.atTime Frame.still
       Frame.coupled Trial.gain Trial.balance Trial.marker Trial.pressure
       Round Round.rulers Round.density Round.stress Round.Einstein
       Closed.sphere Expansion.Index.model Sampling.Detector Sampling.route
       Sampling.tight Sampling.detects Trial.order Trial.symmetry
       Tensor.field Tensor.product Tilt.R Tilt.ein Tilt.rod Tilt.patch Tilt.integral Tilt.reports
       Biaxial.Mix Biaxial.Mix.mass Biaxial.Mix.band Biaxial.Mix.P
       Biaxial.Mix.rho Biaxial.Mix.cell Pilot Pilot.ratio Pilot.passes
    """)},
    **{n: NO_WORK for n in keys("""
       Standards.entire Standards.physical Closing.instability
       Trial.identifies Trial.conserved Trial.intact Trial.transports
       Trial.universal Trial.standardizes Trial.calibrated Trial.pressure_value
       Round.match_field Expansion.Index.field Closed.field
       Biaxial.Mix.dominant Biaxial.Mix.einstein Biaxial.Mix.normal
       Sampling.equivalent Trial.retained Pilot.live Tensor.shearing Tensor.expanding
       Tensor.static Tensor.projection
    """)},
    **{n: NO_SIGNAL for n in keys("""
       Patch.value Patch.finite Patch.zero Frame.fixed Frame.geometric Frame.control
       Tilt.discrepancy Tilt.obstruction Tilt.compensated Scale.absolute
    """)},
    **{n: NO_CONTROL for n in keys("""
       Frame.directional Frame.static Frame.predict Frame.conserved
       Closed.conserved Pilot.one_trial Pilot.static Pilot.source Tensor.fixed_radius
    """)},
    "Calibration.Scale.selects": names("Scale.absolute Patch.value Trial.law"),
    "Calibration.Trial.law": NO_CONTROL + names("Trial.recovered Trial.change_sq"),
    "Calibration.Pilot.test": names("Scale.absolute Trial.law Pilot.static Pilot.one_trial"),
    "Calibration.Tilt.projection": names("Tilt.totalWork Tilt.discrepancy"),
    "Calibration.Biaxial.no_formula": names("Biaxial.Mix.actual Biaxial.Mix.faithful"),
}

# Test that specified proofs really pass through the indicated bridge.
# This concerns the submitted proof terms, not logical necessity.
GATES = [
    (x, y, "Standards.outputs")
    for x in """
      Frame.static Frame.predict Frame.conserved Closed.conserved
      Pilot.static Pilot.source Pilot.one_trial Biaxial.Mix.actual
      Round.energy Expansion.three Tensor.fixed_radius Tensor.calibrated Tensor.fails
    """.split()
    for y in "Trial.transports Trial.transfer Trial.conserved Standards.conserved".split()
] + [
    (x, "Trial.law", "Trial.transports") for x in """
       Frame.static Frame.predict Frame.conserved Pilot.static
       Pilot.source Pilot.one_trial
    """.split()
] + [
    (x, "Pilot.test", "Pilot.read")
    for x in ("Pilot.static", "Pilot.one_trial", "Pilot.source")
] + [
    (x, "Scale.absolute", "Scale.selects")
    for x in ("Trial.law", "Frame.static", "Pilot.static", "Frame.control", "Tilt.read")
] + [
    ("Biaxial.Mix.actual", "Biaxial.Mix.earlier", "Trial.law"),
    ("Tensor.fails", "Biaxial.Mix.earlier", "Trial.law"),
    ("Biaxial.Mix.earlier", "Trial.law", "Patch.value"),
    ("Biaxial.Mix.actual", "Trial.law", "Patch.value"),
    ("Tensor.fails", "Trial.law", "Patch.value"),
    ("Biaxial.Mix.loaded", "Biaxial.Mix.current", "Trial.transports"),
    ("Biaxial.Mix.current", "Trial.standardizes", "Trial.transports"),
    ("Tensor.fixed_radius", "Closed.conserved", "Frame.static"),
    ("Tensor.fails", "Tensor.realized", "Tensor.shearing"),
    ("Tensor.fails", "Biaxial.no_formula", "Biaxial.speeds"),
    ("Tensor.calibrated", "Trial.recovered", "Patch.dominates"),
    ("Trial.retained", "Sampling.equivalent", "Sampling.stable"),
    ("Trial.retained", "Trial.limited", "Trial.interval"),
    ("Trial.escapes", "Sampling.transport", "Sampling.uniform"),
    ("Trial.precision", "Trial.tail_bound", "Trial.interval"),
    ("Trial.intact", "Trial.receives", "PairSource.accessible"),
    ("Pilot.source", "Standards.forecast", "Standards.local_comparison"),
]


def check_gate(graph, x, y, z):
    a, b, c = [NS + k for k in keys(" ".join((x, y, z)))]
    full = routes(graph, a)
    require(b in full and c in full, f"Missing route {x} via {y} to {z}")
    cut = dict(graph)
    cut[b] = []
    require(c not in routes(cut, a), f"Bypass from {x} around {y} to {z}")


# The biaxial work theorem compares a source forecast with a material
# curve. Both must call the transport theorem. The explicit substitution
# in actual also calls transport directly. Record these calls separately
# from the dominator checks, including the two independent inputs to law.
DIRECT = [
    ("Biaxial.Mix.actual", "Biaxial.Mix.earlier"),
    ("Biaxial.Mix.actual", "Biaxial.Mix.loaded"),
    ("Biaxial.Mix.actual", "Trial.transports"),
    ("Biaxial.Mix.earlier", "Trial.law"),
    ("Biaxial.Mix.earlier", "Biaxial.Mix.normal"),
    ("Trial.law", "Patch.value"),
    ("Trial.law", "Trial.transports"),
    ("Biaxial.Mix.loaded", "Biaxial.Mix.current"),
    ("Biaxial.Mix.current", "Trial.standardizes"),
    ("Trial.standardizes", "Trial.transports"),
]


def check_direct(graph):
    for x, y in DIRECT:
        a, b = [NS + k for k in keys(x + " " + y)]
        require(b in graph.get(a, []), f"Missing direct citation {x} -> {y}")


def check_gates(graph):
    require(len(DIRECT) == len(set(DIRECT)), "Repeated citation")
    check_direct(graph)
    print("Checked", len(DIRECT), "direct citations for work, spectroscopy and transport.")
    require(len(GATES) == len(set(GATES)), "Repeated route")
    for triple in GATES:
        check_gate(graph, *triple)
    print("Checked", len(GATES), "mandatory links by cutting the proof graph.")

PROJECT_COUNTS = {
    **control.PLAN.expected,
    ("PhaseChord", "def"): 4, ("PhaseChord", "thm"): 18,
    ("ChordDetector", "def"): 24, ("ChordDetector", "thm"): 30,
    ("ReferenceMotion", "def"): 19, ("ReferenceMotion", "thm"): 27,
    ("ClosingClocks", "def"): 6, ("ClosingClocks", "thm"): 36,
    ("WeightedMarker", "def"): 17, ("WeightedMarker", "thm"): 24,
    ("ClockCode", "def"): 21, ("ClockCode", "thm"): 25,
    ("DoublingTest", "def"): 3, ("DoublingTest", "thm"): 13,
    ("ClockTerminal", "def"): 2, ("ClockTerminal", "thm"): 11,
    ("SectionWork", "def"): 21, ("SectionWork", "thm"): 15,
    ("ClockEnergy", "def"): 18, ("ClockEnergy", "thm"): 21,
    ("ClockRulers", "def"): 23, ("ClockRulers", "thm"): 14,
    ("ClockBulk", "def"): 7, ("ClockBulk", "thm"): 9,
    ("BulkLaw", "def"): 1, ("BulkLaw", "thm"): 5,
    ("VirtualPressure", "def"): 5, ("VirtualPressure", "thm"): 16,
    ("PowerFlow", "def"): 18, ("PowerFlow", "thm"): 25,
    ("RoundCell", "def"): 25, ("RoundCell", "thm"): 29,
    ("ClosedStandards", "def"): 3, ("ClosedStandards", "thm"): 18,
    ("ExpansionWork", "def"): 2, ("ExpansionWork", "thm"): 19,
    ("ExpansionSigns", "def"): 7, ("ExpansionSigns", "thm"): 25,
    ("DetectorTails", "def"): 18, ("DetectorTails", "thm"): 20,
    ("DetectorTest", "def"): 2, ("DetectorTest", "thm"): 4,
    ("CausalScan", "def"): 1, ("CausalScan", "thm"): 7,
    ("ClockScanner", "def"): 7, ("ClockScanner", "thm"): 21,
    ("PhysicalReception", "def"): 1, ("PhysicalReception", "thm"): 12,
    ("GraphClock", "def"): 4, ("GraphClock", "thm"): 17,
    ("ProductGravity", "def"): 29, ("ProductGravity", "thm"): 23,
    ("GraphStrain", "def"): 4, ("GraphStrain", "thm"): 14,
    ("GraphLength", "def"): 3, ("GraphLength", "thm"): 13,
    ("LeafTotals", "def"): 3, ("LeafTotals", "thm"): 13,
    ("BiaxialMetric", "def"): 21, ("BiaxialMetric", "thm"): 27,
    ("BiaxialBand", "def"): 6, ("BiaxialBand", "thm"): 23,
    ("BiaxialField", "def"): 4, ("BiaxialField", "thm"): 24,
    ("BiaxialWork", "def"): 2, ("BiaxialWork", "thm"): 20,
    ("BiaxialSigns", "def"): 23, ("BiaxialSigns", "thm"): 29,
    ("DoubleQubit", "def"): 25, ("DoubleQubit", "thm"): 31,
    ("CalibratedWork", "thm"): 5,
    ("FrameTensor", "def"): 1, ("FrameTensor", "thm"): 10,
    ("ProductConnection", "def"): 4, ("ProductConnection", "thm"): 13,
    ("TensorReading", "def"): 1, ("TensorReading", "thm"): 5,
}
PLAN = ProofPlan(
    HERE / "PhaseChord.lean", NS, "calibration", 854, PROJECT_COUNTS, 313,
    "71b212e5c2134cb9a673bfb8a47d7fe053fda13ba1a834b6e2f5b1c6678ef3a9", ROOTS, NEED, EXCLUDE, 3046,
    "d18989e9ab818ac5c24257fecf1896889cddc9487f1bb3cd8dc8f66532858070",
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
    print(f"Checked {len(names)} named theorems in {len(out)} calibration modules.")
    return out


def relabel(owners, parts):
    return {n: ("calibration" if group in parts else group, k)
            for n, (group, k) in owners.items()}


def inspect(parts, graph, owners):
    for owner, names in parts.items():
        for name in names:
            require(owners.get(name) == (owner, "thm"), "Wrong module for " + name)
    kinds = relabel(owners, parts)
    with contextlib.redirect_stdout(io.StringIO()):
        control.inspect(control.sources(), graph, owners)
    print("Confirmed archived paths and exclusions for all five previous supplements.")
    names = [key for part in parts.values() for key in part]
    require(set(NEED) | set(CHAINS) <= set(ROOTS), "Critical root omitted")
    check_gates(graph)
    check_steps(graph, kinds)
    paths(names, graph, kinds, PLAN)


def check_steps(graph, kinds):
    n = 0
    for start, steps in CHAINS.items():
        seen = routes(graph, NS + start)
        for key in steps.split():
            require(NS + key in seen and kinds[NS + key] == ("calibration", "thm"),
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
    wrong[NS + "Calibration.Frame.static"] = ("PhaseChord", "thm")
    rejects(lambda: inspect(parts, graph, wrong), "Wrong module")
    rejects(lambda: check_axioms(parts["PhaseChord"], report.replace("propext", "sorryAx", 1)),
            "Axiom report")
    sample = "'Check' depends on axioms: [propext,\n Classical.choice,\n Quot.sound]"
    with contextlib.redirect_stdout(io.StringIO()):
        check_axioms(["Check"], sample)
    rejects(lambda: check_axioms(["Check"], sample.replace("Classical.choice", "sorryAx")),
            "Axiom report")
    kinds = relabel(owners, parts)
    for start in CHAINS:
        broken = dict(graph)
        broken[NS + start] = []
        rejects(lambda: check_steps(broken, kinds), "Critical link missing")
    for start, exclusions in EXCLUDE.items():
        bad = dict(graph)
        bad[NS + start] = graph[NS + start] + [PROJECT + exclusions[0]]
        focused = replace(PLAN, roots=[], dependencies={}, exclusions={start: exclusions},
                          local_count=0, paths_digest=digest([]))
        rejects(lambda: paths([], bad, owners, focused), "Invalid exclusion")
    for x, y, z in GATES:
        a, b, c = [NS + k for k in keys(" ".join((x, y, z)))]
        bypass = dict(graph)
        bypass[a] = graph[a] + [c]
        rejects(lambda: check_gate(bypass, x, y, z), "Bypass from")
        broken = dict(graph)
        broken[b] = []
        rejects(lambda: check_gate(broken, x, y, z), "Missing route")
    for x, y in DIRECT:
        a, b = [NS + k for k in keys(x + " " + y)]
        broken = dict(graph)
        broken[a] = [k for k in graph[a] if k != b]
        rejects(lambda: check_direct(broken), "Missing direct citation")
    count = 3 + len(DIRECT) + len(CHAINS) + len(EXCLUDE) + 2*len(GATES)
    print(f"Rejected all {count} alterations (one owner and two axiom reports, "
          f"{len(CHAINS)} broken paths, {len(EXCLUDE)} forbidden dependencies, "
          f"{len(GATES)} missing routes, {len(GATES)} bypasses and "
          f"{len(DIRECT)} erased direct citations).")


def verify(parts):
    require((FORMAL / ".lake/build/lib/lean/SymmetryOrder.olean").is_file(),
            "Build SymmetryOrder with Lake first.")
    prior = {p.source.stem: inventory(p) for p in ARCHIVE}
    prior.update(control.control.sources())
    prior.update(control.sources())
    with tempfile.TemporaryDirectory(prefix="symmetry-calibration-") as tmp:
        first = None
        for module, names in {**prior, **parts}.items():
            print("Compiling", module + ".lean", "with warnings as errors.", flush=True)
            out = lean_call("-R", "..", "-o", str(Path(tmp) / (module + ".olean")),
                            "../" + module + ".lean", folder=tmp)
            if module == "PhaseChord":
                first = out
            if module in prior:
                with contextlib.redirect_stdout(io.StringIO()):
                    check_axioms(names, out)
                print("Verified", len(names), "prior axiom reports.")
            else:
                check_axioms(names, out)
        print("Replaying all local declarations over upstream modules.", flush=True)
        out = lean_call("--run", "../CalibrationAudit.lean", "--list", folder=tmp)
        graph, owners = term_graph(out, PLAN)
        inspect(parts, graph, owners)
        controls(parts, graph, owners, first)
    print("CALIBRATION VERIFICATION PASSED")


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
