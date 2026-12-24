#!/usr/bin/env bash
# Self-test (idea 0001, ADR 0005): renders both parts with default values headless with OpenSCAD and checks them.
# Fails on any ERROR, WARNING or failed assert, and when a bounding box does not fit.
# Idea 0005: fit probe (tests/fit_probe.scad) — divider and card in the insert must not overlap it,
# a divider moved 1 mm along the wall must. Runs in about 40 s.
# Usage: tests/check.sh   (from anywhere; needs openscad and python3)
set -u
here="$(cd "$(dirname "$0")" && pwd)"
src="$here/../src"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
fail=0

# render NAME [openscad -D options...]; renders src/NAME.scad (ADR 0010: one file per part),
# output STL in $tmp/NAME.stl, log in $tmp/NAME.log
render() {
    local name="$1"; shift
    if ! openscad -o "$tmp/$name.stl" "$@" "$src/$name.scad" >"$tmp/$name.log" 2>&1; then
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

# 1. default parameters: the two printed parts (ADR 0009: one divider, one tooth;
#    ADR 0011: one form only, angled, no parallel or herringbone cases)
render insert
render divider

# 2. bounding boxes: insert fits the box (inside 184 x 131 x 64, 0.5 mm per side),
#    the divider fits into a slot
if [ -s "$tmp/insert.stl" ]; then
    python3 "$here/stl_bbox.py" insert "$tmp/insert.stl" 183 130 64 || fail=1
fi
if [ -s "$tmp/divider.stl" ]; then
    python3 "$here/stl_bbox.py" divider "$tmp/divider.stl" \
        "$(dim divider slot_w)" "$(dim divider card_angle)" "$(dim divider wall_height)" "$(dim divider slot_d)" || fail=1
fi

# 3. fit probe (idea 0005): tests/fit_probe.scad renders insert ∩ probe from the model itself.
#    Empty means CGAL reports only the outer volume ("Volumes: 1"); faces that merely touch
#    (divider and card standing on the floor) have no volume and do not count.
# probe NAME EXPECT [openscad -D options...]; EXPECT = empty | solid
probe() {
    local name="$1" expect="$2"; shift 2
    local log="$tmp/probe-$name.log"
    # an empty intersection may stop the export; that is a valid "empty", not an error
    if ! openscad -o "$tmp/probe-$name.stl" "$@" "$here/fit_probe.scad" >"$log" 2>&1 \
        && ! grep -qi "top level object is empty" "$log"; then
        echo "FAIL probe $name: openscad exit code ≠ 0"; sed 's/^/    /' "$log"; fail=1; return 1
    fi
    # the intersection result is often not 2-manifold; only that warning is expected
    if grep -E "ERROR|WARNING|Assertion" "$log" | grep -vq "2-manifold"; then
        echo "FAIL probe $name:"; grep -E "ERROR|WARNING|Assertion" "$log" | grep -v "2-manifold" \
            | sed 's/^/    /'; fail=1; return 1
    fi
    local vols
    vols="$(grep -oE "Volumes: +[0-9]+" "$log" | grep -oE "[0-9]+$" | tail -1)"
    local got=solid
    if [ -z "$vols" ] || [ "$vols" -le 1 ]; then got=empty; fi
    if [ "$got" != "$expect" ]; then
        echo "FAIL probe $name: insert ∩ probe is $got, expected $expect ($(grep -o 'PROBE [^"]*' "$log"))"
        fail=1; return 1
    fi
    echo "ok   probe $name ($got)"
}

# divider in the front, middle and back notch of both slots, one card per slot: no overlap
probe fit empty -D 'probe="fit"'
# counter probe: the same divider 1 mm along the wall overlaps the rack, so it is held in place
for s in 0 1; do
    for d in 1 -1; do
        probe "shift-slot$s-${d}mm" solid -D 'probe="shift"' -D "slot=$s" -D "shift=$d"
    done
done

if [ "$fail" -eq 0 ]; then echo "Selbsttest grün"; else echo "Selbsttest ROT"; fi
exit "$fail"
