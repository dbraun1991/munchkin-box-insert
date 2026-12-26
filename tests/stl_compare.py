#!/usr/bin/env python3
"""Compares the vertices of two STL files, standard library only (idea 0015).

Usage:
  stl_compare.py DELIVERED FRESH
      every vertex of one file must have a vertex of the other within 0.01 mm, in both
      directions; the order in the files does not matter
Exit 0 = same, 1 = different, 2 = usage or file error.
"""
import math
import sys

sys.dont_write_bytecode = True  # no __pycache__ in tests/
from stl_bbox import read_vertices  # noqa: E402

EPS = 0.01  # largest allowed distance between matching vertices, in mm


def cell(v):
    return tuple(math.floor(c / EPS) for c in v)


def unmatched(verts, others):
    """Vertices without a partner in others. Grid cells are EPS wide, so a partner can only be
    in the same cell or one of its neighbours."""
    grid = {}
    for o in others:
        grid.setdefault(cell(o), []).append(o)
    steps = [(x, y, z) for x in (0, -1, 1) for y in (0, -1, 1) for z in (0, -1, 1)]
    missing = []
    for v in verts:
        c = cell(v)
        near = (o for s in steps for o in grid.get((c[0] + s[0], c[1] + s[1], c[2] + s[2]), ()))
        if not any(math.dist(v, o) <= EPS for o in near):
            missing.append(v)
    return missing


def main(argv):
    if len(argv) != 3:
        print(__doc__)
        return 2
    sets = []
    for path in argv[1:]:
        try:
            verts = set(read_vertices(path))
        except OSError as e:
            print(f"{path}: {e.strerror}")
            return 2
        if not verts:
            print(f"{path}: no vertices found")
            return 2
        sets.append(verts)
    delivered, fresh = sets
    old, new = unmatched(delivered, fresh), unmatched(fresh, delivered)
    if old or new:
        print(f"{argv[1]}: DIFFERENT from the model: {len(old)} of {len(delivered)} vertices are not in the "
              f"fresh render, {len(new)} of {len(fresh)} fresh ones are not in the file (tolerance {EPS} mm)")
        return 1
    print(f"{argv[1]}: same {len(delivered)} vertices as the fresh render (tolerance {EPS} mm): ok")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
