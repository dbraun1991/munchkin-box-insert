#!/usr/bin/env python3
"""Joins one part of the split model into a single OpenSCAD file, standard library only (idea 0002).

ADR 0010: src/ stays the only source; the joined file is generated and never edited by hand.
The parameters of params.scad come first, so a Customizer finds them.

Usage:
  merge_scad.py PART SRC_DIR OUT_FILE      PART = insert | divider
Exit 0 = ok, 1 = the result would not be self-contained, 2 = usage error.
"""
import re
import sys
from pathlib import Path

TITLES = {
    "insert": "the insert (card holder), floor down, ready to print",
    "divider": "one loose divider, lying on its flat face, ready to print",
}

HEADER = """\
// Unofficial insert for the Munchkin card game box - {title}.
// License: CC BY 4.0, https://creativecommons.org/licenses/by/4.0/
// Source: https://github.com/dbraun1991/munchkin-box-insert
//
// Self-contained file, generated from the split model in the repository (src/). All sizes in mm.
// Insert and divider must be made with the same parameter values, otherwise they do not fit
// each other. "ADR NNNN" in the comments refers to the decision records in docs/adrs/ there.
//
// The rack teeth are saw teeth: one flank runs exactly in the card direction (card_angle). The
// right rack of a slot is shifted by slot width x tan(card_angle) against the left one, so a
// divider at that angle engages one tooth on each side.
"""

INCLUDE = re.compile(r"^\s*(include|use)\s*<")


def body(path):
    """File content without its leading comment block (written for the split files) and includes."""
    lines = path.read_text(encoding="utf-8").splitlines()
    start = next((i for i, l in enumerate(lines) if not l.startswith("//")), len(lines))
    return "\n".join(l for l in lines[start:] if not INCLUDE.match(l)).strip("\n")


def main(argv):
    if len(argv) != 4 or argv[1] not in TITLES:
        print(__doc__)
        return 2
    part, src, out = argv[1], Path(argv[2]), Path(argv[3])
    text = "\n\n".join([HEADER.format(title=TITLES[part]).rstrip("\n")]
                       + [body(src / f"{name}.scad") for name in ("params", "common", part)]) + "\n"
    if re.search(r"\b(include|use)\s*<", text):
        print(f"{part}: include/use left in the joined file")
        return 1
    # the Thingiverse Customizer is reported to fail on anything but ASCII
    if not text.isascii():
        bad = [f"{i}: {l}" for i, l in enumerate(text.splitlines(), 1) if not l.isascii()]
        print(f"{part}: only ASCII allowed in the joined file, found in line " + "; ".join(bad))
        return 1
    out.write_text(text, encoding="ascii")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
