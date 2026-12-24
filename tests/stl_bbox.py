#!/usr/bin/env python3
"""Bounding-box check for STL files (ASCII and binary) and 3MF files, standard library only.

Usage:
  stl_bbox.py insert  FILE MAX_X MAX_Y MAX_Z
      insert must fit into MAX_X x MAX_Y x MAX_Z (mm)
  stl_bbox.py divider FILE SLOT_W CARD_ANGLE WALL_H SLOT_D
      lying divider (length along X, height along Y, thickness along Z) must fit into a slot:
      height <= WALL_H, thickness <= SLOT_D, and length <= SLOT_W / cos(a) + thickness * tan(a),
      the longest strip of that thickness that fits between the slot's wall faces at angle a.
  stl_bbox.py same    FILE_STL FILE_3MF
      both files must have the same bounding box (each min/max coordinate within 0.01 mm),
      and the 3MF must be in millimetres (idea 0011)
Exit 0 = ok, 1 = does not fit, 2 = usage or file error.
"""
import math
import struct
import sys
import xml.etree.ElementTree as ET
import zipfile

EPS = 1e-3
SAME_EPS = 0.01  # largest allowed difference between STL and 3MF, idea 0011
NS_3MF = "{http://schemas.microsoft.com/3dmanufacturing/core/2015/02}"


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


def read_vertices_3mf(path):
    """Vertices of a 3MF as OpenSCAD writes it: one model part, millimetres, nothing moved."""
    with zipfile.ZipFile(path) as z:
        model = ET.fromstring(z.read("3D/3dmodel.model"))
    unit = model.get("unit", "millimeter")  # millimeter is the default in the 3MF specification
    if unit != "millimeter":
        print(f"{path}: unit is {unit}, expected millimeter")
        sys.exit(1)
    # a transform would move or scale the part without changing its vertices
    if any(e.get("transform") for e in model.iter()):
        print(f"{path}: transforms are not supported")
        sys.exit(2)
    return [tuple(float(v.get(k)) for k in "xyz") for v in model.iter(NS_3MF + "vertex")]


def corners(path):
    """[min x, y, z, max x, y, z]"""
    verts = read_vertices_3mf(path) if path.endswith(".3mf") else read_vertices(path)
    if not verts:
        print(f"{path}: no vertices found")
        sys.exit(2)
    return [f(v[i] for v in verts) for f in (min, max) for i in range(3)]


def bbox(path):
    c = corners(path)
    return [c[i + 3] - c[i] for i in range(3)]


def same(stl, mf):
    diff = max(abs(a - b) for a, b in zip(corners(stl), corners(mf)))
    ok = diff <= SAME_EPS
    size = " x ".join(f"{x:.2f}" for x in bbox(mf))
    print(f"{mf}: {size} mm, differs from STL by {diff:.4f} mm (max {SAME_EPS}): {'ok' if ok else 'DIFFERENT'}")
    return 0 if ok else 1


def main(argv):
    if len(argv) == 4 and argv[1] == "same":
        return same(argv[2], argv[3])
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
