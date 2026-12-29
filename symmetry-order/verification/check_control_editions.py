"""Check the bilingual clock and gravitational response supplement. Pass --pdf with PyMuPDF for layout checks."""

from pathlib import Path
from urllib.parse import unquote
import argparse
import check_control as control
import hashlib
import re

ROOT = Path(__file__).resolve().parent
FILES = {
    "CONTROL.en.md": "72759d08131478e31265a586f8f9771a796fc4f09ac723ac9a46a7e8032497cc",
    "CONTROL.en.pdf": "9be26c6a05808b11abf6de5b0176e3c47baa3149f631e3e8740dd209ccf2c2e1",
    "CONTROL.en.typ": "7b9623dd8f49e07ac08c52c2d0713ec8546343a7767d8caa80d23054f94df575",
    "CONTROL.md": "01b5f09d7624a42c427cbbd24770ba8e975c44905479d66ec8950e7b43bae518",
    "CONTROL.pdf": "876c1db4e54303adcf3edfd11e73e0754132c9a4d8ec86fbc296ac936327953c",
    "CONTROL.proofs.md": "fc2b172ef9bc8941dd120fee0065900fb1df33db7567d87a20af2d75285cbe8e",
    "CONTROL.txt": "c4322b9836591b5a4f5131a2cdb6a747ae9214f6cdcb4f9f4a7c630e190cf9af",
    "CONTROL.typ": "54f8849e0251a404fe40e0b587fea54a4cce9ed97d772dccd37798f0311de6eb",
    "Capture.lean": "a5cf291be44f2c7bdd67c9145201f8e7ac01f231fb0324bf017d534222ac7ad3",
    "CausalClock.lean": "57e02c58e53d13b29855c40710447850a8215d108a693213ee89051b24cbbe87",
    "ClockAxes.lean": "ce7234fdc4c1cdf19c636a56222441b09a80d4bfc38c2173af1452d9f40b924d",
    "ClockBranch.lean": "b81dbb0d65b3f15a6d06c9b850acd021ac8a12b53c56ff4519464229698df08f",
    "ClockChain.lean": "c132e6534406c62c44954aae206e6255d70c88c67b92707e70508fbb41cc0749",
    "ClockGravity.lean": "58dbb5ee618f2c31040c0ba590bc350b97e819d4c3a51b6af4e80569c3b4428f",
    "ControlAudit.lean": "4f310aca0182704df2bb4af269e4e5aea316e12550128f395d7c8ab6f81ab81c",
    "Controller.lean": "e4032ff5d1ea4dd8ff5dfdbc8732aa76094de59be5ac1a667a1001ce7820fd9b",
    "MatchedDrive.lean": "26796b87d6ff13799b8bbd9efb46f1d7410fbc51bdc16840f55b979bc5cd5998",
    "OpticalChain.lean": "78cec28072ce56a95c36e3de654dabd20844d52b3ca303109a7cb2b21ad479fc",
    "QuantumRecord.lean": "cb0ba4181eff8daa0a89a7e6666f4cdf1c869c90da7d20a63eee748684eff801",
    "Reach.lean": "1cfd0629b899cf01da0e1bbe7c39f1407f5f939953877e2dc371ba6ff1aca316",
    "Throat.lean": "f3e762459b5484e122b24694f1ce04eacf878f1a407d322b7e4e34c1c3e05ee9",
    "UniformTube.lean": "9a6392a42bd5e63e8d279cfcbbbbb1b6d68a279c822483cb2c75282a7d65e8dc",
    "check_control.mjs": "2799f475fc169eb2825fb60a1fc8d3948b4406467214c3d41ef043917aa14ce6",
    "check_control.py": "cafdfb70fb9a4faf3795c155e40d01a93bd547b38e7c68f4a65fc6e0c7a34f18",
    "control-clocks.svg": "2a8db8b0da3954449870a8d47e9f7c1820572db3a867875b229dbea55b81e873",
    "control-fork.svg": "bed7e8a357e391ead469474f218b25797830dae692ba97dff030c80ac22378f7",
    "control-gains.svg": "0e945ae93c756aa9a5141d57b68397a92b1a75b15c44d38fdb5ca346fa825fc9",
    "control-ramp.svg": "7a14494256abdbf2860dcf51dab8e48d818fe1a26261b34cceac3876076a9c3f",
    "control-range.svg": "374577fb3fdb9ffd7e07ce95188a767e9f45244d6aacf1e8374c92e983cc4525",
    "control-shear.svg": "f6ea8f944741034df85ce9e475ed5107df60374e7bfac94ab2b89b976e23ff80",
    "control.html": "ebb82fbd4bb3c8d60ce49ca1de968a595036a2b49fd755f083006a3d1eab0fd5",
    "control_cases.py": "564b5db13cff08d4df84a38cdae44ec462e8ab29680428841d213f82cb06217b",
    "control_plot.py": "1b7986bd9b972a9526d8e634663808fb3093b2af9955bbad549c6e82c6de9ac4",
}


def read(name):
    return (ROOT / name).read_text(encoding="utf-8")


def require(test, message):
    if not test:
        raise ValueError(message)


def check_pdf(base, pages):
    import pymupdf

    with pymupdf.open(ROOT / (base + ".pdf")) as document:
        require(len(document) == len(pages), "PDF page count")
        require([t[2] for t in document.get_toc()] == list(range(1,81)), "Bookmark destinations")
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
            expected = re.findall(r"\]\((https://[^)\n]+)\)", block)
            actual = {unquote(link["uri"]) for link in page.get_links()}
            require(set(expected) == actual, f"Link destinations on page {n}")


def examine(lang, pdf):
    base = "CONTROL" + lang
    text = read(base + ".md")
    pages = text.strip().split("\n\n---\n\n")
    require(len(pages)==80, "Section count")
    if pdf:
        check_pdf(base,pages)
    displays = re.findall(r'^#numberedeq\("(\d+)"\)\[(.+)\]$', read(base+".typ"), re.M)
    expected = list(range(1,133))
    require([int(n) for n,_ in displays]==expected, "Typst labels")
    require(list(map(int,re.findall(r"\\tag\{(\d+)\}",text)))==expected, "Markdown labels")
    targets = re.findall(r"/symmetry-order/verification/([a-zA-Z0-9_./]+\.lean)#L(\d+)", text)
    require(len(targets)==252, "Expected 252 proof references")
    for name,ln in targets:
        path = (ROOT/name).resolve()
        require(path.is_relative_to(ROOT), "Invalid repository path")
        line = read(name).splitlines()[int(ln)-1]
        require(re.search(r"\b(theorem|structure|def|abbrev) ",line), f"Source line {name}:{ln}")
    math = [re.findall(r"\$\$.*?\$\$|\$[^$]+\$",s,flags=re.S) for s in pages]
    pins = [re.findall(r"\]\((https://github\.com/beiyu252/papers/blob/[a-f0-9]{40}/[^)]+)\)", block) for block in pages]
    proof_counts = {file: sum(n==file for n, _ in targets) for file in [module+".lean" for module in control.SOURCES]}
    require(all(proof_counts.values()), "Missing supplement proof layer")
    require(sum(len(loc) for loc in pins) >= len(targets), "Missing pinned sources")
    figures = re.findall(r"!\[.*?\]\((control-\w+\.svg)\)", text)
    require(figures == re.findall(r'#graphic\("(control-\w+\.svg)"\)', read(base+".typ"))
            and len(set(figures)) == len(figures) == 6, "Control figure inventory")
    references = re.findall(r"https://doi\.org/[^)]+", text)
    require(len(references) == len(set(references)) == 16, "Bibliography inventory")
    require(len(re.findall(r"(?m)^## \d+　", text)) == 75, "Missing section")
    require(all("/43e792b250b6a40b0dc092dc4326bd4ea5122b41/" in u for line in pins for u in line if ".lean#L" in u),
            "Unexpected proof revision")
    return math,displays,targets,pins,figures,references


def check_index():
    report = read("CONTROL.txt").splitlines()
    require(report[-1] == "CONTROLLER VERIFICATION PASSED", "Verification incomplete")
    for item in ("Read 773 project modules, 18533 declarations",
                 "12781 theorem constants", "Rejected all 16 alterations",
                 "Verified 121 specified internal links from 35 critical results.",
                 "105 roots, 3909 paths", "39 groups of 1630 exclusions",
                 "Passed 6282 scalar and matrix-entry checks in 96 groups.",
                 "Detected 105 changed predictions in 16 groups."):
        require(any(item in line for line in report), "Missing run record " + item)
    names = control.sources()
    expected = [(n.removeprefix(control.NS), f+".lean") for f, ns in names.items() for n in ns]
    found = re.findall(
        r"\| (\d+) \| \[\x60([^\x60]+)\x60\]\((\w+\.lean)#L(\d+)\)( ★)?"
        r" \| \[L(\d+)\]\(CONTROL.txt#L(\d+)\) \|", read("CONTROL.proofs.md"))
    require(len(found)==len(expected)==595, "Incorrect proof index size")
    for i,(row,item) in enumerate(zip(found,expected,strict=True),1):
        number,name,src,at,star,label,ln=row
        require(int(number)==i and (name,src)==item and label==ln, f"Index entry {i}")
        require(bool(star)==(name in control.ROOTS), f"Unmarked root {name}")
        body=read(src).splitlines()[int(at)-1]
        require(re.search(r"\btheorem\s+"+re.escape(name.split(".")[-1])+r"\b",body),
                f"Declaration {i}")
        require(report[int(ln)-1].startswith("'"+control.NS+name+"' depends on axioms:"),
                f"Axiom report {i}")
    print("Matched all 595 source lines and axiom reports, including 105 audit roots.")


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--pdf",action="store_true",help="inspect PDF labels, links and outlines with PyMuPDF")
    options=parser.parse_args()
    for file,digest in FILES.items():
        data = (ROOT/file).read_bytes()
        if not file.endswith(".pdf"):
            data=data.replace(b"\r\n",b"\n")
        require(hashlib.sha256(data).hexdigest()==digest, f"File differs from archived edition: {file}")
    check_index()
    zh = examine("",options.pdf)
    en = examine(".en",options.pdf)
    require(zh==en,"Bilingual math or proof links differ")
    print(f"{len(FILES)} files, 80 pages, 132 numbered equations and 252 proof links checked per edition.")
    if options.pdf:
        print("Both PDF outlines, body margins, visible equation labels and link destinations checked.")


if __name__=="__main__":
    main()
