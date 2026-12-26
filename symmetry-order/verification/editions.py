"""Consistency tests for the two editions of the symmetry–order preprint.

These checks compare artifacts. They neither prove mathematical assertions nor
certify the semantic equivalence of the prose. Only the standard library is used.
"""

from __future__ import annotations

from dataclasses import dataclass
from pathlib import Path
import re

ROOT = Path(__file__).resolve().parent
PROOF_REVISION = "c2620f78620c17109688b3318fc2124f30cbd13f"
RUN_REVISION = "1356885d261e423be4261edbdc6352865cc6f5ad"
TRACE_ROOTS = (
    ("gravitational_energy", 20),
    ("gyroscope_energy", 18),
    ("sampled_energy", 13),
    ("fixed_prediction", 22),
    ("Radial.Kinetic.Gas.particles_to_gravity", 21),
    ("Radial.ScalarCycle.counterexample", 25),
)
BLOB = f"https://github.com/beiyu252/papers/blob/{PROOF_REVISION}/symmetry-order/verification/"
INDEX_LINK = re.compile(
    r"\[\x60([^\x60\]]+)\x60\]\((formal/SymmetryOrder(?:/[\w]+)*\.lean)#L(\d+)\)"
)
SOURCE = re.compile(r"formal/SymmetryOrder(?:/[\w]+)*\.lean#L\d+")
FORMULA = re.compile(r"\$\$[\s\S]*?\$\$|\$[^$\n]+\$")
TAGS = [str(i) for i in range(1, 53)]
FIGURES = (
    "split",
    "threshold",
    "errors",
    "tail",
    "closed",
    "analyzer",
    "kinetic",
    "cycle",
    "size",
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
    if len(a) != 235 or len(b) != len(a):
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
    for name in (
        "RESULTS.txt",
        "MOVING.txt",
        "REVIEW.txt",
        "PREDICTION.txt",
        "TESTS.txt",
    ):
        if archive + name not in article:
            raise ValueError(f"{source} missing archived run record {name}")
    if BLOB + "Applications.lean" not in article:
        raise ValueError(f"{source} missing archived external examples")


def typst_check(typ: str, locations: list[str]) -> None:
    if re.findall(r'#numberedeq\("(\d+)"\)', typ) != TAGS:
        raise ValueError("Unexpected Typst equation numbering")
    targets = re.findall(r'#link\("([^"]+\.lean#L\d+)"\)', typ)
    if targets != locations:
        raise ValueError("Different Typst proof references")
    if re.findall(r'#graphic\("figures/(\w+)\.svg"\)', typ) != list(FIGURES):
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
)


def check_fragments(text: str, root: Path = ROOT) -> None:
    """Check every printed Lean block, including Unicode, whitespace and line breaks."""
    blocks = re.findall(r"^\x60\x60\x60lean\n(.*?)\n\x60\x60\x60$", text, re.M | re.S)
    if len(blocks) != len(EXTRACTS):
        raise ValueError("Missing Lean source extract")
    for actual, (name, start, end) in zip(blocks, EXTRACTS):
        path = root / "formal" / "SymmetryOrder" / "Gravity" / (name + ".lean")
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
    if [len(items) for items in counts] != [3, 3, 3, 4, 6]:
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
        if re.findall(r"!\[.*?\]\(figures/(\w+)\.svg\)", doc) != list(FIGURES):
            raise ValueError("Missing or reordered figure")
    if printed_counts(zh) != printed_counts(en):
        raise ValueError("Different verification counts in Appendix C")
    if appendix(zh) != appendix(en):
        raise ValueError("Different appendix values")
    pages = [d.strip().split("\n\n---\n\n") for d in (zh, en)]
    if len(pages[0]) != 85 or len(pages[1]) != 85:
        raise ValueError("Expected 85 aligned text sections in each edition")
    inline = displays = 0
    urls = []
    for at, (left, right) in enumerate(zip(*pages), 1):
        headings = [
            re.findall(r"^#{2,3} ((?:[A-D]|\d+)(?:\.\d+)*)　", s, re.M)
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
    if (inline, displays, len(urls), len(set(urls))) != (1256, 213, 256, 238):
        raise ValueError("Unexpected v3.0 formula or proof-reference inventory")
    check_cycle(zh)
    check_cycle(en)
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
