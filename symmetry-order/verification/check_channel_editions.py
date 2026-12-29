"""Check the bilingual short-step, spatial and propagation supplement. Pass --pdf with PyMuPDF for layout checks."""

from pathlib import Path
from urllib.parse import unquote
import argparse
import hashlib
import re

ROOT = Path(__file__).resolve().parent
FILES = {
    "CHANNEL.md": "816bdff182bc838c87f37e61c89073e35c990fe7afaa3b425d502a2c3092e0fa",
    "CHANNEL.en.md": "dd7f4cbe711ab12ca71f1b20e67f4837dfe2ae625be39eee79be612c1e07d825",
    "CHANNEL.typ": "031855e8d2f3cf3c5c38324f01df92f34c27b16a6b850043a41cacafe74618a9",
    "CHANNEL.en.typ": "20e6ed9a7b0c8fdfa44056a786e995ae9f003e67abf143c249535428f78b7a53",
    "CHANNEL.pdf": "ca46a7e538380a49876861b503a657045843e57c896b06bdea081597db69ca46",
    "CHANNEL.en.pdf": "a075542d253d019dbd4ed04404f3cb5ab4add5eb553467b5288b5ededb3a2568",
    "channel.svg": "0ecc5c0d6008ad0eb44ebd5507217a87f7b25bd6aebeb31fd066624acb2915d9",
    "channel_plot.py": "7226dda9a94371b4c766c470c8f9027b8a390f2c09e1a0fa9c4cdcb9d010a1bc",
    "channel.html": "3fca6a6a9c020f3c9ada2800bcabdf840e28769df53f9f04b0f7cf2fa0e9b7b0",
    "check_channel.mjs": "26cd6e2b87bac005f8644694577d9b4cbbfda0f249c16783aa42cdf54ab40492",
    "chain.html": "36cfeccea5130bba3c9d99a48829752b920e61e6eddc82ba0670d3d253353a5c",
    "chain_plot.py": "5187ce83ce04b0556363bca634451e081558ece7af28a6b59e91b11553d569cd",
    "chain.svg": "383863c102a9e36bbc166a62a9c7f346f756a29d1cf6a3ab241410a5d40ec1c8",
    "check_chain.mjs": "e61daf5abdfb5bab6e3be419eea624f5576d7e923c830722cd2261794e8b7b3a",
    "SpatialLimit.lean": "5a6ec547c910089eec9f420987ed4a542b9cb038151fb05d8212a0d999dd5a0c",
    "check_limit.py": "8e025efafcc1e070766225a7dc40252caf91a5bdf8119160bcbdd0f04e60e6d9",
    "LIMIT.txt": "e5b25dc45b1cce12587adf9fc8a8cca4484110d7e8f85928d007b097b2497efd",
    "propagation.html": "5224417861da174861ab0464a480f64d16bd3859731c1b0a25b20a27253de606",
    "propagation_plot.py": "4fb85b349ed879ca952cc276c8be96f855999de3ebd51f18dfd35c1da3638543",
    "propagation.svg": "3d3ef781940083ce2aceb6fef307675c16eb7540215b3bbe4a2b619930707b3e",
    "check_propagation.mjs": "1a539b01ecae53cb5fed5ef556b57ec81d91b8b8ea9ce8cecf2faa84d2f74fb6",
    "Propagation.lean": "a9028f9d1f32317b1c00d2e9ca843dea6c5a5af29269a48a97f83648c123ccfc",
    "check_propagation.py": "6f10d5b3940bc6fdd6964e4f7b9f1d1888d96c7960a300dcebb6bbc1abe455e4",
    "PROPAGATION.txt": "e878ce4883b152e0d73f178ca4b1e18476a0461be9f586fc3bcf231b2ec54ff1",
    "ClosedChannel.lean": "8e8de64d4a11d608d753d67418cdee92fe1945aa4e025a8d4cb3b6baee1f9985",
    "ChannelAudit.lean": "784f0f004fb11af716ee03dd5d3b258a24c7375c18076038aa757bb35d2ad221",
    "CHANNEL.txt": "e65f77e1deec58758eef16da95b4b8657797cbd0b376c4c64c03083fa124f9d7",
    "check_channel.py": "57f16edcc7740ec3ed74251df3055999e0f86d810aeb247e02f248300d94a892",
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
        require(
            [t[2] for t in document.get_toc()] == list(range(1, 47)),
            "Bookmark destinations",
        )
        for n, (page, block) in enumerate(zip(document, pages, strict=True), 1):
            require("\ufffd" not in page.get_text(), f"Missing glyph on page {n}")
            spans = [
                t
                for b in page.get_text("dict", flags=pymupdf.TEXTFLAGS_TEXT)["blocks"]
                for line in b["lines"]
                for t in line["spans"]
                if 44 < t["bbox"][1] < 665
            ]
            require(
                spans
                and all(
                    35 < t["bbox"][0] and t["bbox"][2] < 462 and t["bbox"][3] < 657
                    for t in spans
                ),
                f"Body outside margins on page {n}",
            )
            expected = re.findall(r"\\tag\{(\d+)\}", block)
            tags = [
                w[4][1:-1]
                for w in page.get_text("words")
                if abs(w[2] - page.rect.width + 43) < 0.2
                and re.fullmatch(r"\(\d+\)", w[4])
            ]
            require(expected == tags, f"Equation labels on page {n}")
            expected = re.findall(r"\]\((https://[^)\n]+)\)", block)
            actual = {unquote(link["uri"]) for link in page.get_links()}
            require(set(expected) == actual, f"Link destinations on page {n}")


def examine(lang, pdf):
    base = "CHANNEL" + lang
    text = read(base + ".md")
    pages = text.strip().split("\n\n---\n\n")
    require(len(pages) == 46, "Section count")
    if pdf:
        check_pdf(base, pages)
    displays = re.findall(
        r'^#numberedeq\("(\d+)"\)\[(.+)\]$', read(base + ".typ"), re.M
    )
    expected = list(range(1, 100))
    require([int(n) for n, _ in displays] == expected, "Typst labels")
    require(
        list(map(int, re.findall(r"\\tag\{(\d+)\}", text))) == expected,
        "Markdown labels",
    )
    targets = re.findall(
        r"/symmetry-order/verification/([a-zA-Z0-9_./]+\.lean)#L(\d+)", text
    )
    require(len(targets) == 138, "Expected 138 proof references")
    for name, ln in targets:
        path = (ROOT / name).resolve()
        require(path.is_relative_to(ROOT), "Invalid repository path")
        line = read(name).splitlines()[int(ln) - 1]
        require(
            re.match(r"^(theorem|structure|def|abbrev) ", line),
            f"Source line {name}:{ln}",
        )
    math = [re.findall(r"\$\$.*?\$\$|\$[^$]+\$", s, flags=re.S) for s in pages]
    pins = [
        re.findall(
            r"\]\((https://github\.com/beiyu252/papers/blob/[a-f0-9]{40}/[^)]+)\)",
            block,
        )
        for block in pages
    ]
    proof_counts = {
        file: sum(n == file for n, _ in targets)
        for file in ("ClosedChannel.lean", "SpatialLimit.lean", "Propagation.lean")
    }
    require(all(proof_counts.values()), "Missing supplement proof layer")
    require(sum(len(loc) for loc in pins) >= len(targets), "Missing pinned sources")
    return math, displays, targets, pins


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--pdf",
        action="store_true",
        help="inspect PDF labels, links and outlines with PyMuPDF",
    )
    options = parser.parse_args()
    for file, digest in FILES.items():
        data = (ROOT / file).read_bytes()
        if not file.endswith(".pdf"):
            data = data.replace(b"\r\n", b"\n")
        require(
            hashlib.sha256(data).hexdigest() == digest,
            f"File differs from archived edition: {file}",
        )
    zh = examine("", options.pdf)
    en = examine(".en", options.pdf)
    require(zh == en, "Bilingual math or proof links differ")
    print(
        f"{len(FILES)} files, 46 pages, 99 numbered equations and 138 proof links checked per edition."
    )
    if options.pdf:
        print(
            "Both PDF outlines, body margins, visible equation labels and link destinations checked."
        )


if __name__ == "__main__":
    main()
