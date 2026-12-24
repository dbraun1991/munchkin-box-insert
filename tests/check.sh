#!/usr/bin/env bash
# Self-test (idea 0001, ADR 0005): renders all parts headless with OpenSCAD and checks them.
# Fails on any ERROR, WARNING or failed assert, and when a bounding box does not fit.
# Usage: tests/check.sh   (from anywhere; needs openscad and python3)
set -u
here="$(cd "$(dirname "$0")" && pwd)"
model="$here/../src/munchkin-box-insert.scad"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
fail=0

# render NAME [openscad -D options...]; output STL in $tmp/NAME.stl, log in $tmp/NAME.log
render() {
    local name="$1"; shift
    if ! openscad -o "$tmp/$name.stl" "$@" "$model" >"$tmp/$name.log" 2>&1; then
        echo "FAIL $name: openscad exit code ≠ 0"; sed 's/^/    /' "$tmp/$name.log"; fail=1; return 1
    fi
    if grep -qE "ERROR|WARNING|Assertion" "$tmp/$name.log"; then
        echo "FAIL $name:"; grep -E "ERROR|WARNING|Assertion" "$tmp/$name.log" | sed 's/^/    /'; fail=1; return 1
    fi
    if [ ! -s "$tmp/$name.stl" ]; then
        echo "FAIL $name: empty STL"; fail=1; return 1
    fi
    echo "ok   $name"
}

# value KEY from the DIM echo line of a log
dim() { grep -o "DIM .*" "$tmp/$1.log" | grep -oE "$2=[0-9.e+-]+" | head -1 | cut -d= -f2; }

# 1. default parameters: all three printed parts
render insert         -D 'part="insert"'
render divider-1-tooth -D 'part="divider"' -D teeth_engaged=1
render divider-2-teeth -D 'part="divider"' -D teeth_engaged=2

# 2. parallel variant (card_angle = 0) with slim values must render as well
slim=(-D card_angle=0 -D rack_wall=1.2 -D tooth_depth=1.0 -D card_clearance=0.5)
render parallel-insert    -D 'part="insert"' "${slim[@]}"
render parallel-divider-1 -D 'part="divider"' -D teeth_engaged=1 "${slim[@]}"
render parallel-divider-2 -D 'part="divider"' -D teeth_engaged=2 "${slim[@]}"

# 3. bounding boxes: insert fits the box (inside 184 x 131 x 64, 0.5 mm per side),
#    each divider fits into a slot
if [ -s "$tmp/insert.stl" ]; then
    python3 "$here/stl_bbox.py" insert "$tmp/insert.stl" 183 130 64 || fail=1
fi
for d in divider-1-tooth divider-2-teeth parallel-divider-1 parallel-divider-2; do
    [ -s "$tmp/$d.stl" ] || continue
    python3 "$here/stl_bbox.py" divider "$tmp/$d.stl" \
        "$(dim "$d" slot_w)" "$(dim "$d" card_angle)" "$(dim "$d" wall_height)" "$(dim "$d" slot_d)" || fail=1
done

if [ "$fail" -eq 0 ]; then echo "Selbsttest grün"; else echo "Selbsttest ROT"; fi
exit "$fail"
