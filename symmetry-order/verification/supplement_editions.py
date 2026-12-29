"""Checks shared by the two bilingual 5.5 supplements. Python 3.11+."""

import argparse
from dataclasses import dataclass
import hashlib
from pathlib import Path
import re
from types import ModuleType
from urllib.parse import unquote

from check_channel import require

ROOT = Path(__file__).resolve().parent
# Support DOI paths containing balanced parentheses.
LINK = re.compile(r"\]\((https://(?:[^()\s]|\([^()\s]*\))+)\)")
SOURCE = re.compile(
    r"\[([^\]\n]+)\]\(https://github\.com/beiyu252/papers/blob/"
    r"([a-f0-9]{40})/symmetry-order/verification/(\w+\.lean)#L(\d+)\)"
)
NUMBERED = re.compile(
    r"^\*\*(?:引理|定理|命题|推论|Lemma|Theorem|Proposition|Corollary) +(\d+)", re.M
)


def read(name):
    return (ROOT / name).read_text(encoding="utf-8")


def links(text):
    return [unquote(link) for link in LINK.findall(text)]


@dataclass(frozen=True)
class Edition:
    name: str
    checker: ModuleType
    files: dict[str, str]
    proof: str
    previous: str
    pages: int
    equations: int
    results: int
    proofs: int
    references: int
    figures: tuple[str, ...]
    witnesses: tuple[str, ...]


def check_pdf(base, pages):
    import pymupdf

    with pymupdf.open(ROOT / (base + ".pdf")) as document:
        require(len(document) == len(pages), "PDF page count")
        require([t[2] for t in document.get_toc()] == list(range(1,len(pages)+1)), "Bookmark destinations")
        for n, (page, block) in enumerate(zip(document, pages, strict=True), 1):
            require("\ufffd" not in page.get_text(), f"Missing glyph on page {n}")
            spans=[t for b in page.get_text("dict", flags=pymupdf.TEXTFLAGS_TEXT)["blocks"]
                for line in b["lines"] for t in line["spans"] if 44<t["bbox"][1]<665]
            require(spans and all(35<t["bbox"][0] and (t["bbox"][2]<463 or not t["text"].strip())
                and t["bbox"][3]<657 for t in spans), f"Body outside margins on page {n}")
            expected = re.findall(r"\\tag\{(\d+)\}", block)
            tags = [w[4][1:-1] for w in page.get_text("words")
                    if abs(w[2] - page.rect.width + 43) < .2 and re.fullmatch(r"\(\d+\)", w[4])]
            require(expected == tags, f"Equation labels on page {n}")
            for w in page.get_text("words"):
                if abs(w[2] - page.rect.width + 43) < .2 and re.fullmatch(r"\(\d+\)", w[4]):
                    require(all(t["bbox"][0] >= w[0] or t["bbox"][2] < w[0]-8 or
                        min(t["bbox"][3],w[3]) <= max(t["bbox"][1],w[1])+2
                        for t in spans), f"Equation intrudes on its tag on page {n}")
            expected = links(block)
            actual = {unquote(link["uri"]) for link in page.get_links()}
            require(set(expected) == actual, f"Link destinations on page {n}")


def check_index(spec):
    prefix, module = spec.name, spec.checker
    report = read(prefix + ".txt").splitlines()
    require(report[-1] == prefix + " VERIFICATION PASSED", "Incomplete run")
    for item in spec.witnesses:
        require(any(item in line for line in report), "Missing record " + item)
    cut = report.index("Replaying all local declarations over upstream modules.")
    require(read(prefix + ".axioms.txt").splitlines() == report[:cut],
            "Axiom excerpt is not the prefix of the full run")

    parts = module.sources()
    expected = [(n.removeprefix(module.NS), f + ".lean")
                for f, ns in parts.items() for n in ns]
    index = read(prefix + ".proofs.md")
    pattern = (
        r"\| (\d+) \| \[\x60([^\x60]+)\x60\]\((\w+\.lean)#L(\d+)\)( ★)?"
        r" \| \[L(\d+)\]\(" + prefix + r"\.axioms\.txt#L(\d+)\) \|"
    )
    found = re.findall(pattern, index)
    require(len(found) == len(expected) == module.PLAN.named, "Incorrect proof index size")
    contents = {file + ".lean": read(file + ".lean").splitlines() for file in parts}
    cited = set()
    for i, (row, item) in enumerate(zip(found, expected, strict=True), 1):
        number, name, src, at, star, label, ln = row
        require(int(number) == i and (name, src) == item and label == ln, f"Index entry {i}")
        require(bool(star) == (name in module.ROOTS), "Invalid root mark " + name)
        body = contents[src][int(at) - 1]
        label = re.search(r"\btheorem\s+(\S+)", body)
        require(label and ("." + name).endswith("." + label[1]), f"Declaration {i}")
        require(0 < int(ln) <= cut, f"Axiom line out of range {ln}")
        start = "'" + module.NS + name + "' "
        require(report[int(ln)-1].startswith((start + "depends on axioms:",
                                             start + "does not depend on any axioms")),
                f"Axiom report {i}")
        cited.add(int(ln))
    require(len(cited) == len(found), "Duplicate report line")
    print(f"Matched {len(found)} source lines with reports and {len(module.ROOTS)} root checks.")


def examine(spec, suffix, pdf):
    stem = spec.name + suffix
    text, typ = read(stem + ".md"), read(stem + ".typ")
    pages = text.strip().split("\n\n---\n\n")
    require(len(pages) == spec.pages, "Page count")
    require([int(n) for n in re.findall(r"(?m)^## (\d+)　", text)] == list(range(1, spec.pages)),
            "Out-of-order supplement section")
    if pdf:
        check_pdf(stem, pages)

    displays = re.findall(r'^#numberedeq\("(\d+)"\)\[(.+)\]$', typ, re.M)
    expected = list(range(1, spec.equations + 1))
    require([int(n) for n, _ in displays] == expected, "Typst numbering")
    require(list(map(int, re.findall(r"\\tag\{(\d+)\}", text))) == expected, "Markdown numbering")
    require(list(map(int, NUMBERED.findall(text))) == list(range(1, spec.results + 1)),
            "Out-of-order results")
    targets = SOURCE.findall(text)
    require(len(targets) == text.count(".lean#L") == spec.proofs, "Proof reference count")
    sources = {file + ".lean" for file in spec.checker.SOURCES}
    require(sources <= {name for _, _, name, _ in targets}, "Missing supplement proof layer")
    for label, revision, name, ln in targets:
        path = (ROOT / name).resolve()
        require(path.is_relative_to(ROOT), "Invalid repository path")
        line = read(name).splitlines()[int(ln)-1]
        require(re.search(r"\b(theorem|structure|def|abbrev|inductive) ", line)
                and label.split(".")[-1] in line, f"Source line {name}:{ln}")
        require(revision == (spec.proof if name in sources else spec.previous),
                "Wrong proof revision " + name)

    figures = re.findall(r"!\[.*?\]\(([\w-]+\.svg)\)", text)
    expect = [spec.name.lower() + "-" + f + ".svg" for f in spec.figures]
    require(figures == expect == re.findall(r'#graphic\("([\w-]+\.svg)"', typ), "Figure inventory")
    urls = links(text)
    require(len(urls) == text.count("https://") == spec.references, "URL count")
    require(len({u for u in urls if u.startswith("https://doi.org/")}) == 16, "Bibliography")
    return displays, figures, [
        (NUMBERED.findall(page), re.findall(r"\$\$.*?\$\$|\$[^$]+\$", page, re.S),
         SOURCE.findall(page),
         [u.replace(".en.md", ".md") for u in links(page)])
        for page in pages
    ]


def run(spec):
    parser = argparse.ArgumentParser(description=f"Check both editions of {spec.name}.")
    parser.add_argument("--pdf", action="store_true", help="inspect layout and links with PyMuPDF")
    options = parser.parse_args()
    for file, digest in spec.files.items():
        data = (ROOT / file).read_bytes()
        if not file.endswith(".pdf"):
            data = data.replace(b"\r\n", b"\n")
        require(hashlib.sha256(data).hexdigest() == digest, "File changed " + file)
    check_index(spec)
    zh = examine(spec, "", options.pdf)
    en = examine(spec, ".en", options.pdf)
    require(zh == en, "Bilingual results, math or references differ")
    print(f"Checked {len(spec.files)} files and both editions, each with {spec.pages} pages, "
          f"{spec.results} results, {spec.equations} equations and {spec.proofs} Lean links.")
    if options.pdf:
        print("Both PDF outlines, margins, visible equation labels and destinations checked.")
