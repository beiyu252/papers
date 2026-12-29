"""Local verification for the preprint (Python >= 3.10).

Default: compare hashes, bilingual displays/anchors and computational logs.
--lean additionally rebuilds the Lean library and replays its declarations.
--pdf additionally verifies navigation and page alignment using PyMuPDF.
No repository credentials, unrelated papers, or online APIs are used.
"""

from __future__ import annotations

import argparse
import hashlib
import os
import re
import subprocess
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
PAPER = HERE.parent
FORMAL = HERE / "formal"


def read(path):
    return path.read_text(encoding="utf-8")


def check(ok, why):
    if not ok:
        raise SystemExit(f"FAIL  {why}")


def manifest():
    entries = set()
    for row in read(PAPER / "SHA256SUMS").splitlines():
        digest, name = row.split("  ", 1)
        path = (PAPER / name).resolve()
        check(path.is_relative_to(PAPER) and name not in entries, name)
        check(path.is_file(), f"missing {name}")
        data = path.read_bytes()
        if path.suffix != ".pdf":
            data = data.replace(b"\r\n", b"\n")
        check(hashlib.sha256(data).hexdigest() == digest, f"changed {name}")
        entries.add(name)
    names = ["paper", "paper.en"]
    required = {f"{name}.{ext}" for name in names for ext in ("pdf", "typ", "md")}
    required.update(
        {
            "layout.typ",
            "README.md",
            "verification/REPLAY.txt",
            "verification/RESULTS.txt",
            "verification/experiments.py",
            "verification/exact.py",
            "verification/check.py",
            "verification/formal/Audit.lean",
        }
    )
    required.update(
        str(path.relative_to(PAPER).as_posix())
        for path in (FORMAL / "SymmetryOrderLaw").glob("*.lean")
    )
    required.update(
        {
            "verification/formal/SymmetryOrderLaw.lean",
            "verification/formal/lake-manifest.json",
            "verification/formal/lean-toolchain",
            "verification/formal/lakefile.toml",
            "verification/README.md",
            "verification/figures.py",
            "figures/orbit.svg",
            "figures/refine.svg",
            "figures/slope.svg",
        }
    )
    check(required <= entries, "manifest entries missing")
    print(f"PASS  {len(entries)} SHA-256 entries")


def manuscripts():
    pair = []
    for name in ["paper", "paper.en"]:
        s = read(PAPER / (name + ".md"))
        anchors = re.findall(r'<a id="sec-([0-9a-z]+)"></a>', s)
        displays = re.findall(r"^\$\$\n(.*?)\n\$\$$", s, re.DOTALL | re.MULTILINE)
        check(len(anchors) == len(set(anchors)), f"duplicate anchor in {name}")
        check(len(displays) * 2 == s.count("$$"), f"unbalanced display in {name}")
        check(
            all(p.count("$") % 2 == 0 for p in s.split("\n\n")),
            f"unbalanced math in {name}",
        )
        chapters = re.findall(r"\]\(#sec-([0-9a-z]+)\)", s)
        check(all(x in anchors for x in chapters) and len(chapters) == 19, "contents")
        links = set(re.findall(r"https://doi\.org/[^\s]+\)(?=\.)", s))
        for fig in re.findall(r"\]\((figures/[a-z]+\.svg)\)", s):
            check((PAPER / fig).is_file(), f"missing figure {fig}")
        pair.append((anchors, displays, chapters, links))
    check(pair[0] == pair[1], "editions disagree on displays, links, or section order")
    print(
        f"PASS  bilingual agreement, {len(anchors)} sections, {len(displays)} displays"
    )
    return anchors


def command(args, where):
    env = os.environ.copy()
    env.update(OPENBLAS_NUM_THREADS="1", MKL_NUM_THREADS="1", PYTHONIOENCODING="utf-8")
    out = subprocess.run(
        args, cwd=where, env=env, check=True, encoding="utf-8", stdout=subprocess.PIPE
    ).stdout
    return out.strip()


def compute():
    output = []
    for test in ["experiments.py", "exact.py"]:
        output.append(
            test + "\n" + command([sys.executable, "-W", "error", "-B", test], HERE)
        )
    check(
        "\n\n".join(output) == read(HERE / "RESULTS.txt").strip(),
        "numerical or exact output",
    )
    print("PASS  numerical and exact results match RESULTS.txt")


def formal_layout():
    source = FORMAL / "SymmetryOrderLaw"
    modules = sorted(source.glob("*.lean"))
    names = {"SymmetryOrderLaw." + x.stem for x in modules} | {"SymmetryOrderLaw"}
    replay = read(HERE / "REPLAY.txt")
    proof_files = [*modules, FORMAL / "SymmetryOrderLaw.lean"]
    logged = set(re.findall(r"^module (\S+)\s+declarations", replay, re.MULTILINE))
    check(names == logged, "a Lean source is missing from the recorded replay")
    matches = re.search(
        r"^PASS\s+modules (\d+)\s+kernel declarations (\d+)\s+roots (\d+)$",
        replay,
        re.MULTILINE,
    )
    check(matches and int(matches[1]) == len(names), "module count")
    contributions = re.findall(
        r"^module \S+\s+declarations (\d+)$", replay, re.MULTILINE
    )
    shared = re.findall(
        r"^shared \S+\s+same statement and proof$", replay, re.MULTILINE
    )
    check(
        sum(map(int, contributions)) - len(shared) == int(matches[2]),
        "unique kernel declarations",
    )
    thms = sum(
        len(re.findall(r"^theorem ", read(path), re.MULTILINE)) for path in proof_files
    )
    roots = re.findall(r"^checked (\S+)$", replay, re.MULTILINE)
    expected = re.findall(
        r"\x60(SymmetryOrderLaw\.[a-zA-Z0-9_.]+)", read(FORMAL / "Audit.lean")
    )
    check(len(roots) == len(set(roots)) == int(matches[3]), "audit root count")
    check(set(roots) == set(expected), "audit targets and recorded roots")
    check(
        "axioms #[Classical.choice, Quot.sound, propext]" in replay,
        "recorded axiom inventory",
    )
    zh = read(PAPER / "paper.md")
    en = read(PAPER / "paper.en.md")
    for locale, items in (
        (
            zh,
            [
                f"{thms} 条以",
                f"{matches[1]} 个模块",
                f"{matches[2]} 个内核声明",
                f"{matches[3]} 个指定结论",
            ],
        ),
        (
            en,
            [
                f"{thms} statements declared",
                f"{matches[1]} modules",
                f"{matches[2]} kernel declarations",
                f"{matches[3]} named conclusions",
            ],
        ),
    ):
        check(all(item in locale for item in items), "paper and replay counts")
    print(f"PASS  source inventory, {len(names)} modules, {thms} named theorems")
    print(
        "      Inventory alone does not replay proofs. Use --lean for the kernel check."
    )


def kernel():
    subprocess.run(["lake", "build"], cwd=FORMAL, check=True)
    out = command(
        ["lake", "env", "lean", "-DwarningAsError=true", "--run", "Audit.lean"], FORMAL
    )
    # Import order can differ between platforms. Compare the full inventory.
    check(
        sorted(out.splitlines())
        == sorted(read(HERE / "REPLAY.txt").strip().splitlines()),
        "kernel replay differs from REPLAY.txt",
    )
    print(out.splitlines()[-1])


def pdf_checks(anchors):
    import pymupdf as fitz

    navigation = []
    for name in ["paper", "paper.en"]:
        with fitz.open(PAPER / (name + ".pdf")) as doc:
            outlines = doc.get_toc()
            check(
                len(doc) == len(anchors) + 2 and len(outlines) == len(anchors),
                name + " pagination",
            )
            check(
                [t[2] for t in outlines] == list(range(3, len(doc) + 1)),
                name + " outlines",
            )
            check(sum(t[0] == 1 for t in outlines) == 19, "chapter count")
            external = set()
            for j, pg in enumerate(doc):
                body = pg.get_text()
                check(
                    len(body) > 90
                    and not any(
                        part in body
                        for part in [
                            "\ufffd",
                            "STUDYSUMMARYTAG",
                            "Noto Serif SC",
                            "UNIQUECHAPTERDIVIDER",
                            "Libertinus Serif",
                            "$$",
                            "\\operatorname",
                        ]
                    ),
                    f"{name} page {j + 1}",
                )
                for x0, y0, x1, y1, txt, *_ in pg.get_text("words"):
                    check(
                        x0 >= 45
                        and x1 <= pg.rect.width - 44
                        and y0 >= 10
                        and y1 <= pg.rect.height - 10,
                        f"{name} page {j + 1}, word outside margins: {txt}",
                    )
                local = set()
                for link in pg.get_links():
                    if link["kind"] == fitz.LINK_GOTO:
                        dest = link["page"]
                        check(0 <= dest < len(doc), name + " invalid internal target")
                        local.add(dest)
                    elif link["kind"] == fitz.LINK_URI:
                        external.add(link["uri"])
                if j == 1:
                    check(
                        {a[2] - 1 for a in outlines if a[0] == 1} <= local,
                        name + " incomplete contents",
                    )
                if j > 1:
                    check({0, 1} <= local, name + " missing navigation links")
            check(
                len([u for u in external if u.startswith("https://doi.org/")]) == 19,
                "DOI links",
            )
            check(
                "https://github.com/beiyu252/papers/tree/main/"
                "symmetry-order-conservation-law/verification" in external,
                "public verification link",
            )
            navigation.append(([(a, c) for a, _, c in outlines], external))
    check(navigation[0] == navigation[1], "PDF navigation differs")
    print(
        f"PASS  two editions of {len(anchors) + 2} pages, aligned bookmarks, margins and targets"
    )


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--lean",
        action="store_true",
        help="build and run the independent Lean kernel audit",
    )
    parser.add_argument(
        "--pdf", action="store_true", help="inspect both editions with PyMuPDF"
    )
    args = parser.parse_args()
    manifest()
    anchors = manuscripts()
    compute()
    formal_layout()
    if args.pdf:
        pdf_checks(anchors)
    if args.lean:
        kernel()


if __name__ == "__main__":
    main()
