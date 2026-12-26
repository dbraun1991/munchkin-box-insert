#!/usr/bin/env bash
# Self-test (idea 0001, ADR 0005): renders all parts with default values headless with OpenSCAD and checks them.
# Fails on any ERROR, WARNING or failed assert, and when a bounding box does not fit.
# Idea 0005: fit probe (tests/fit_probe.scad) — divider and card in the insert must not overlap it,
# a divider moved 1 mm along the wall must.
# Idea 0011: the 3MF print files in stl/ must have the same bounding box as the STL files.
# Idea 0015: the STL files in stl/ must match the freshly rendered ones, so forgotten re-exports turn red.
# Idea 0009: also renders the three test pieces; independent renders run in parallel, at most
# max_jobs at a time.
# Usage: tests/check.sh   (from anywhere; needs openscad and python3)
set -u
here="$(cd "$(dirname "$0")" && pwd)"
src="$here/../src"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
fail=0
max_jobs=4

# start NAME COMMAND [args...]: runs COMMAND in the background, at most max_jobs at a time.
# Output goes to $tmp/NAME.out; a result other than 0 leaves $tmp/NAME.failed, because a
# background job cannot set the variable fail.
names=()
start() {
    local name="$1"; shift
    while [ "$(jobs -rp | wc -l)" -ge "$max_jobs" ]; do wait -n; done
    names+=("$name")
    { "$@" || touch "$tmp/$name.failed"; } >"$tmp/$name.out" 2>&1 &
}
# finish: waits for all started jobs, prints their output in start order, collects failures
finish() {
    wait
    local name
    for name in "${names[@]}"; do
        cat "$tmp/$name.out"
        [ -e "$tmp/$name.failed" ] && fail=1
    done
    names=()
}

# render NAME [openscad -D options...]; renders src/NAME.scad (ADR 0010: one file per part),
# output STL in $tmp/NAME.stl, log in $tmp/NAME.log
render() {
    local name="$1"; shift
    if ! openscad -o "$tmp/$name.stl" "$@" "$src/$name.scad" >"$tmp/$name.log" 2>&1; then
        echo "FAIL $name: openscad exit code ≠ 0"; sed 's/^/    /' "$tmp/$name.log"; return 1
    fi
    if grep -qE "ERROR|WARNING|Assertion" "$tmp/$name.log"; then
        echo "FAIL $name:"; grep -E "ERROR|WARNING|Assertion" "$tmp/$name.log" | sed 's/^/    /'; return 1
    fi
    if [ ! -s "$tmp/$name.stl" ]; then
        echo "FAIL $name: empty STL"; return 1
    fi
    echo "ok   $name"
}

# value KEY from the DIM echo line of a log
dim() { grep -o "DIM .*" "$tmp/$1.log" | grep -oE "$2=[0-9.e+-]+" | head -1 | cut -d= -f2; }

# box_check NAME: the part must fit the box; the limits come from the DIM line of its own log
# (idea 0013): inside length and width - 2 x box_clearance, height = box_height.
# A missing value makes python3 fail, so the check turns red instead of passing.
box_check() {
    local limits
    limits="$(python3 -c 'import sys
l, w, h, c = map(float, sys.argv[1:])
print(l - 2 * c, w - 2 * c, h)' \
        "$(dim "$1" box_length)" "$(dim "$1" box_width)" "$(dim "$1" box_height)" "$(dim "$1" box_clearance)")" \
        || { echo "FAIL $1: box values missing in the DIM line"; return 1; }
    # shellcheck disable=SC2086  # three numbers, split on purpose
    python3 "$here/stl_bbox.py" insert "$tmp/$1.stl" $limits
}

# 1. default parameters: the two printed parts (ADR 0009: one divider, one tooth;
#    ADR 0011: one form only, angled, no parallel or herringbone cases) and the test pieces
#    (idea 0009)
for part in insert divider test_rack test_divider test_frame; do
    start "render-$part" render "$part"
done
finish

# 2. bounding boxes: insert fits the box (limits from params.scad, idea 0013),
#    the divider fits into a slot, the fit frame (idea 0009) fits the box like the insert
if [ -s "$tmp/insert.stl" ]; then
    box_check insert || fail=1
fi
if [ -s "$tmp/divider.stl" ]; then
    python3 "$here/stl_bbox.py" divider "$tmp/divider.stl" \
        "$(dim divider slot_w)" "$(dim divider card_angle)" "$(dim divider wall_height)" "$(dim divider slot_d)" || fail=1
fi
if [ -s "$tmp/test_frame.stl" ]; then
    box_check test_frame || fail=1
fi

# delivered print files (idea 0011): 3MF and STL of a part have the same bounding box
for part in insert divider; do
    python3 "$here/stl_bbox.py" same "$here/../stl/$part.stl" "$here/../stl/$part.3mf" || fail=1
done

# delivered STL files are up to date (idea 0015): same vertices as the renders from step 1.
# A part that failed to render is already red and has nothing to compare with.
stale=0
for part in insert divider test_rack test_divider test_frame; do
    [ -s "$tmp/$part.stl" ] || continue
    file="${part/_/-}.stl"
    if [ ! -f "$here/../stl/$file" ]; then
        echo "FAIL stl/$file is missing"; stale=1
    elif ! python3 "$here/stl_compare.py" "$here/../stl/$file" "$tmp/$part.stl"; then
        echo "FAIL stl/$file does not match the model"; stale=1
    fi
done
if [ "$stale" -ne 0 ]; then
    echo "     Regenerate the print files: commands in README.md, section \"Drucken\""
    fail=1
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
        echo "FAIL probe $name: openscad exit code ≠ 0"; sed 's/^/    /' "$log"; return 1
    fi
    # the intersection result is often not 2-manifold; only that warning is expected
    if grep -E "ERROR|WARNING|Assertion" "$log" | grep -vq "2-manifold"; then
        echo "FAIL probe $name:"; grep -E "ERROR|WARNING|Assertion" "$log" | grep -v "2-manifold" \
            | sed 's/^/    /'; return 1
    fi
    local vols
    vols="$(grep -oE "Volumes: +[0-9]+" "$log" | grep -oE "[0-9]+$" | tail -1)"
    local got=solid
    if [ -z "$vols" ] || [ "$vols" -le 1 ]; then got=empty; fi
    if [ "$got" != "$expect" ]; then
        echo "FAIL probe $name: insert ∩ probe is $got, expected $expect ($(grep -o 'PROBE [^"]*' "$log"))"
        return 1
    fi
    echo "ok   probe $name ($got)"
}

# divider in the front, middle and back notch of both slots, one card per slot: no overlap
start probe-fit probe fit empty -D 'probe="fit"'
# counter probe: the same divider 1 mm along the wall overlaps the rack, so it is held in place
for s in 0 1; do
    for d in 1 -1; do
        start "probe-shift$s$d" probe "shift-slot$s-${d}mm" solid -D 'probe="shift"' -D "slot=$s" -D "shift=$d"
    done
done
finish

if [ "$fail" -eq 0 ]; then echo "Selbsttest grün"; else echo "Selbsttest ROT"; fi
exit "$fail"
