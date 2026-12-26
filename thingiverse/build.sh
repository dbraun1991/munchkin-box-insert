#!/usr/bin/env bash
# Builds the Thingiverse upload package in dist/thingiverse/ from scratch (idea 0002). Uploads nothing.
#   files/   print files (STL, 3MF) from stl/ and one self-contained .scad per part, joined from src/
#   images/  PNG renders of all parts
#   beschreibung.md  title, description (English, German; ADR 0006), tags, license
# Stops with an error, leaving no package, when stl/ is out of date or a joined .scad does not give
# the same geometry as the STL.
# Usage: thingiverse/build.sh   (from anywhere; needs openscad with a display for the images, python3)
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
root="$(dirname "$here")"
out="$root/dist/thingiverse"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
unset OPENSCADPATH   # the joined files must not find anything of src/
max_jobs=4
parts=(insert divider test_rack test_divider test_frame)

die() { echo "FEHLER: $*" >&2; exit 1; }

# scad NAME ARGS...: runs openscad in the background, log in $tmp/NAME.log; trouble leaves
# $tmp/NAME.failed, because a background job cannot stop the script
scad() {
    local name="$1"; shift
    while [ "$(jobs -rp | wc -l)" -ge "$max_jobs" ]; do wait -n || true; done
    { openscad "$@" >"$tmp/$name.log" 2>&1 && ! grep -qE "ERROR|WARNING|Assertion" "$tmp/$name.log" \
        || touch "$tmp/$name.failed"; } &
}
finish() {
    wait
    local f failed=0
    for f in "$tmp"/*.failed; do
        [ -e "$f" ] || continue
        failed=1; echo "--- $(basename "$f" .failed)" >&2; cat "${f%.failed}.log" >&2
    done
    [ "$failed" -eq 0 ] || die "OpenSCAD: $1"
}

rm -rf "$out"
pkg="$tmp/package"
mkdir -p "$pkg/files" "$pkg/images"

# 1. joined source models, each rendered in a folder that holds nothing else
for part in insert divider; do
    python3 "$here/merge_scad.py" "$part" "$root/src" "$pkg/files/$part.scad" || die "$part.scad"
    mkdir "$tmp/alone-$part"
    cp "$pkg/files/$part.scad" "$tmp/alone-$part/"
    scad "alone-$part" -o "$tmp/alone-$part/$part.stl" "$tmp/alone-$part/$part.scad"
done

# 2. print files are up to date with the model (check of idea 0015) and complete
for part in "${parts[@]}"; do
    scad "$part" -o "$tmp/$part.stl" "$root/src/$part.scad"
done
finish "Modell lässt sich nicht rendern"
for part in "${parts[@]}"; do
    file="${part/_/-}.stl"
    python3 "$root/tests/stl_compare.py" "$root/stl/$file" "$tmp/$part.stl" \
        || die "stl/$file passt nicht zum Modell. Neu erzeugen: Befehle im README, Abschnitt „Drucken“"
    cp "$root/stl/$file" "$pkg/files/"
done
for part in insert divider; do
    python3 "$root/tests/stl_bbox.py" same "$root/stl/$part.stl" "$root/stl/$part.3mf" \
        || die "stl/$part.3mf passt nicht zur STL. Neu erzeugen: Befehle im README, Abschnitt „Drucken“"
    cp "$root/stl/$part.3mf" "$pkg/files/"
    python3 "$root/tests/stl_compare.py" "$root/stl/$part.stl" "$tmp/alone-$part/$part.stl" \
        || die "zusammengefügte $part.scad ergibt nicht dieselbe Geometrie wie stl/$part.stl"
done

# 3. images, straight from the model
for part in "${parts[@]}"; do
    scad "image-$part" -o "$pkg/images/${part/_/-}.png" --render --imgsize=1600,1200 --viewall \
        --autocenter --camera=0,0,0,55,0,25,0 --colorscheme=Tomorrow "$root/src/$part.scad"
done
finish "Bilder lassen sich nicht rendern (braucht eine grafische Sitzung)"
for part in "${parts[@]}"; do
    [ -s "$pkg/images/${part/_/-}.png" ] || die "Bild ${part/_/-}.png fehlt"
done

# 4. text
cp "$here/beschreibung.md" "$pkg/"

mkdir -p "$root/dist"
cp -r "$pkg" "$out"
echo "Paket fertig: $out"
(cd "$out" && find . -type f | sort)
