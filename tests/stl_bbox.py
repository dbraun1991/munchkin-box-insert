#!/usr/bin/env python3
"""Bounding-box check for STL files (ASCII and binary), standard library only.

Usage:
  stl_bbox.py insert  FILE MAX_X MAX_Y MAX_Z
      insert must fit into MAX_X x MAX_Y x MAX_Z (mm)
  stl_bbox.py divider FILE SLOT_W CARD_ANGLE WALL_H SLOT_D
      lying divider (length along X, height along Y, thickness along Z) must fit into a slot:
      height <= WALL_H, thickness <= SLOT_D, and length <= SLOT_W / cos(a) + thickness * tan(a),
      the longest strip of that thickness that fits between the slot's wall faces at angle a.
Exit 0 = ok, 1 = does not fit, 2 = usage or file error.
"""
import math
import struct
import sys

EPS = 1e-3


def read_vertices(path):
    with open(path, "rb") as f:
        data = f.read()
    if len(data) >= 84:
        n = struct.unpack_from("<I", data, 80)[0]
        if 84 + 50 * n == len(data):
            verts = []
            for i in range(n):
                vals = struct.unpack_from("<12f", data, 84 + 50 * i)
                verts.extend([vals[3:6], vals[6:9], vals[9:12]])
            return verts
    verts = []
    for line in data.decode("ascii", errors="replace").splitlines():
        parts = line.split()
        if len(parts) == 4 and parts[0] == "vertex":
            verts.append(tuple(float(p) for p in parts[1:]))
    return verts


def bbox(path):
    verts = read_vertices(path)
    if not verts:
        print(f"{path}: no vertices found")
        sys.exit(2)
    return [max(v[i] for v in verts) - min(v[i] for v in verts) for i in range(3)]


def main(argv):
    if len(argv) == 6 and argv[1] == "insert":
        size = bbox(argv[2])
        limit = [float(a) for a in argv[3:6]]
    elif len(argv) == 7 and argv[1] == "divider":
        size = bbox(argv[2])
        slot_w, angle, wall_h, slot_d = (float(a) for a in argv[3:7])
        a = math.radians(angle)
        limit = [slot_w / math.cos(a) + size[2] * math.tan(a), wall_h, slot_d]
    else:
        print(__doc__)
        return 2
    ok = all(s <= m + EPS for s, m in zip(size, limit))
    fmt = lambda v: " x ".join(f"{x:.2f}" for x in v)
    print(f"{argv[2]}: {fmt(size)} mm, limit {fmt(limit)} mm: {'ok' if ok else 'TOO BIG'}")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main(sys.argv))
