"""Consistency tests for the two editions of the symmetry–order preprint.

These checks compare artifacts. They neither prove mathematical assertions nor
certify the semantic equivalence of the prose. Only the standard library is used.
"""

from __future__ import annotations

from dataclasses import dataclass
from pathlib import Path
import re

ROOT = Path(__file__).resolve().parent
PROOF_REVISION = "e9792573447c3a8f91d0c865d3018624ddf43a16"
RUN_REVISION = "51794b963219ffd52fa39c1e5107b387c9c4a5c9"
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
)
BLOB = f"https://github.com/beiyu252/papers/blob/{PROOF_REVISION}/symmetry-order/verification/"
INDEX_LINK = re.compile(
    r"\[\x60([^\x60\]]+)\x60\]\((formal/SymmetryOrder(?:/[\w]+)*\.lean)#L(\d+)\)"
)
SOURCE = re.compile(r"formal/SymmetryOrder(?:/[\w]+)*\.lean#L\d+")
FORMULA = re.compile(r"\$\$[\s\S]*?\$\$|\$[^$\n]+\$")
TAGS = [str(i) for i in range(1, 220)]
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
    if len(a) != 637 or len(b) != len(a):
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
        "RATE.txt",
        "SHARP.txt",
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
    if [len(items) for items in counts] != [3, 3, 3, 4, 10]:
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

    The comparisons only bind selected formulas to this version. Lean handles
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
    }
    for n, target in expected.items():
        if (
            tagged.get(n) != target
            if n >= 169
            else tagged.get(n, "").count(target) != 1
        ):
            raise ValueError(f"Incorrect rate transcription in ({n})")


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
    if len(pages[0]) != 187 or len(pages[1]) != 187:
        raise ValueError("Expected 187 aligned text sections in each edition")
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
    if (inline, displays, len(urls), len(set(urls))) != (2097, 442, 447, 399):
        raise ValueError("Unexpected v4.1 formula or proof-reference inventory")
    check_cycle(zh)
    check_cycle(en)
    check_rates(zh)
    check_rates(en)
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
