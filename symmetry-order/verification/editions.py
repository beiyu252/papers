"""Consistency tests for the two editions of the symmetry–order preprint.

These checks compare artifacts. They neither prove mathematical assertions nor
certify the semantic equivalence of the prose. Only the standard library is used.
"""

from __future__ import annotations

from dataclasses import dataclass
from pathlib import Path
import re

ROOT = Path(__file__).resolve().parent
PROOF_REVISION = "e4f0834bcc672aaeaa0c95ac908acb7b0e788251"
RUN_REVISION = "46808c668039458e903af461d2970aa4e9815ca9"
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
)
BLOB = f"https://github.com/beiyu252/papers/blob/{PROOF_REVISION}/symmetry-order/verification/"
INDEX_LINK = re.compile(
    r"\[\x60([^\x60\]]+)\x60\]\((formal/SymmetryOrder(?:/[\w]+)*\.lean)#L(\d+)\)"
)
SOURCE = re.compile(r"formal/SymmetryOrder(?:/[\w]+)*\.lean#L\d+")
FORMULA = re.compile(r"\$\$[\s\S]*?\$\$|\$[^$\n]+\$")
TAGS = [str(i) for i in range(1, 401)]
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
)
FILES = {
    f"paper{lang}.{ext}" for lang in ("", ".en") for ext in ("md", "pdf", "typ")
} | {f"figures/{name}.svg" for name in FIGURES}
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
    *(f"Theorem {i}" for i in range(52, 107)),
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
    if len(a) != 1146 or len(b) != len(a):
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


def source_locations(md: str, allowed: set[str]) -> list[str]:
    urls = re.findall(r"\]\(([^)\s]+\.lean#L[^)\s]*)\)", md)
    if len(urls) != md.count(".lean#L"):
        raise ValueError("Malformed paper source link")
    for url in urls:
        if not url.startswith(BLOB) or url.removeprefix(BLOB) not in allowed:
            raise ValueError(f"Unindexed or unpinned paper source link {url}")
    return urls


def check_run_links(article: str, trace: str, source: str) -> None:
    """Match a line to the requested root and the actual path count."""
    root = "https://github.com/beiyu252/papers/blob/"
    archive = f"{root}{RUN_REVISION}/symmetry-order/verification/"
    lines = trace.splitlines()
    expected = []
    for theorem, size in TRACE_ROOTS:
        name = theorem if "." in theorem else "Radial.EinsteinInput." + theorem
        if lines.count(name) != 1:
            raise ValueError(f"Ambiguous or absent path root {name}")
        number = lines.index(name) + 1
        count = 0
        for line in lines[number:]:
            if not line.startswith("  -> "):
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
        if theorem.startswith(("Directional.", "Kasner.")):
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
    if BLOB + "Applications.lean" not in article:
        raise ValueError(f"{source} missing archived external examples")


def typst_check(typ: str, locations: list[str]) -> None:
    if re.findall(r'#numberedeq\("(\d+)"\)', typ) != TAGS:
        raise ValueError("Unexpected Typst equation numbering")
    targets = re.findall(r'#link\("([^"]+\.lean#L\d+)"\)', typ)
    if targets != locations:
        raise ValueError("Different Typst proof references")
    if re.findall(r'#graphic\("figures/([\w-]+)\.svg"\)', typ) != list(FIGURES):
        raise ValueError("Missing or reordered Typst figure")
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
    if [len(items) for items in counts] != [3, 3, 3, 4, 14]:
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
    (169) through (400) to this edition. Lean handles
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
    if printed_counts(zh) != printed_counts(en):
        raise ValueError("Different verification counts in Appendix C")
    if appendix(zh) != appendix(en):
        raise ValueError("Different appendix values")
    pages = [d.strip().split("\n\n---\n\n") for d in (zh, en)]
    if len(pages[0]) != 290 or len(pages[1]) != 290:
        raise ValueError("Expected 290 aligned text sections in each edition")
    inline = displays = 0
    urls = []
    for at, (left, right) in enumerate(zip(*pages), 1):
        headings = [
            re.findall(r"^#{2,3} ((?:[A-E]|\d+)(?:\.\d+)*)　", s, re.M)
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
        paths = [source_locations(s, allowed) for s in (left, right)]
        if paths[0] != paths[1]:
            raise ValueError(f"Different paper proof references in section {at}")
        urls.extend(paths[0])
    if (inline, displays, len(urls), len(set(urls))) != (2852, 629, 737, 613):
        raise ValueError("Unexpected v5.1 formula or proof-reference inventory")
    check_cycle(zh)
    check_cycle(en)
    check_rates(zh)
    check_rates(en)
    log = (ROOT / "KASNER.txt").read_text("utf-8")
    for article in (zh, en):
        kasner_table(article, log)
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
