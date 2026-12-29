"""Check the bilingual short-step supplement. Pass --pdf with PyMuPDF for layout checks."""

from pathlib import Path
from urllib.parse import unquote
import argparse
import hashlib
import re

ROOT = Path(__file__).resolve().parent
FILES = {
    "CHANNEL.md": "464e2badbd9e3ae6d9acf6cd4792c422fcc228e2a2f99b52800c4a934527ef3a",
    "CHANNEL.en.md": "d04f742f20683cc691789e8bedda5039d5458cd94c401f5e7d254614acb64596",
    "CHANNEL.typ": "760ecdb8d7b86d097d2ec385617e43ba8bd49cf38ee7a222d4d0af16499b5b3e",
    "CHANNEL.en.typ": "5a1bb1cb2704628df6749888d35e5a83f77963ba90693f0198132fc34bd24871",
    "CHANNEL.pdf": "fbdcaf6143f8cd80ba4c78b22b76c6d66595de2d7d085641ff47ddef6e8087ef",
    "CHANNEL.en.pdf": "dfb3c35d10b5504aea80d3d260855ac205f460f7d204ea1b0f9a4fd3a2af843c",
    "channel.svg": "0ecc5c0d6008ad0eb44ebd5507217a87f7b25bd6aebeb31fd066624acb2915d9",
    "channel_plot.py": "7226dda9a94371b4c766c470c8f9027b8a390f2c09e1a0fa9c4cdcb9d010a1bc",
    "channel.html": "3fca6a6a9c020f3c9ada2800bcabdf840e28769df53f9f04b0f7cf2fa0e9b7b0",
    "check_channel.mjs": "26cd6e2b87bac005f8644694577d9b4cbbfda0f249c16783aa42cdf54ab40492",
    "ClosedChannel.lean": "8e8de64d4a11d608d753d67418cdee92fe1945aa4e025a8d4cb3b6baee1f9985",
    "ChannelAudit.lean": "7399ff1fe30fb610039681d822b3de4b47f7844918eeb29924385d00829ad083",
    "CHANNEL.txt": "e65f77e1deec58758eef16da95b4b8657797cbd0b376c4c64c03083fa124f9d7",
    "check_channel.py": "7a01537b7ee4521ac3cf7090b07fe05d6b93ae7a27a0eaea6d37d211604ad3f5",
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
            [t[2] for t in document.get_toc()] == list(range(1, 19)),
            "Bookmark destinations",
        )
        for n, (page, block) in enumerate(zip(document, pages, strict=True), 1):
            require("\ufffd" not in page.get_text(), f"Missing glyph on page {n}")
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
    require(len(pages) == 18, "Section count")
    if pdf:
        check_pdf(base, pages)
    displays = re.findall(
        r'^#numberedeq\("(\d+)"\)\[(.+)\]$', read(base + ".typ"), re.M
    )
    expected = list(range(1, 42))
    require([int(n) for n, _ in displays] == expected, "Typst labels")
    require(
        list(map(int, re.findall(r"\\tag\{(\d+)\}", text))) == expected,
        "Markdown labels",
    )
    targets = re.findall(
        r"/symmetry-order/verification/([a-zA-Z0-9_./]+\.lean)#L(\d+)", text
    )
    require(len(targets) == 50, "Expected 50 proof references")
    for name, ln in targets:
        path = (ROOT / name).resolve()
        require(path.is_relative_to(ROOT), "Invalid repository path")
        line = read(name).splitlines()[int(ln) - 1]
        require(
            re.match(r"^(theorem|structure|def|abbrev) ", line),
            f"Source line {name}:{ln}",
        )
    math = [re.findall(r"\$\$.*?\$\$|\$[^$]+\$", s, flags=re.S) for s in pages]
    return math, displays, targets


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
        f"{len(FILES)} files, 18 sections, 41 numbered equations and 50 proof links checked per edition."
    )
    if options.pdf:
        print(
            "Both PDF outlines, visible equation labels and link destinations checked."
        )


if __name__ == "__main__":
    main()
