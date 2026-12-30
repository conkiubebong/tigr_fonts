#!/usr/bin/env bash
set -euo pipefail

if [[ ( $# -ne 3 && $# -ne 4 ) || ! $2 =~ ^[0-9a-fA-F]{64}$ ]]; then
    echo "Usage: bash tools/verify-app-package.sh <archive.zip> <sha256> <preview-dir> [calibration-dir]" >&2
    exit 2
fi

archive="$(cd "$(dirname "$1")" && pwd -P)/$(basename "$1")"
expected="$(printf '%s' "$2" | tr '[:upper:]' '[:lower:]')"
mkdir -p "$3"
preview="$(cd "$3" && pwd -P)"
calibration=""
if [[ $# -eq 4 ]]; then
    [[ -f "$4/app/hint/TigrUI-Regular-9.ttf" ]] || { echo "Calibration faces missing" >&2; exit 2; }
    calibration="$(cd "$4" && pwd -P)"
fi
compiler="${DAOMAI:-daomai}"
workspace="$(mktemp -d)"
trap 'rm -rf -- "$workspace"' EXIT

actual="$(shasum -a 256 "$archive" | cut -d ' ' -f 1)"
[[ "$actual" == "$expected" ]] || { echo "Archive checksum differs" >&2; exit 1; }
unzip -q "$archive" -d "$workspace"
(cd "$workspace" && shasum -a 256 -c SHA256SUMS)
fonts="$workspace/fonts"

cd "$(dirname "$0")/.."
"$compiler" --version
paths=(--path src --path tools)
for dir in modules/*/; do paths+=(--path "$dir"); done
lucide="modules/tigr_daomaiui/daomaiui/resources/lucide.ttf"

if [[ $(uname -s) == Darwin ]]; then
    # Build standalone Mach-O tools on Darwin, where `run --native` is unavailable.
    "$compiler" build tools/score.tg --mem-stats "${paths[@]}" -o "$workspace/score"
    "$compiler" build tools/readability.tg --mem-stats --features font-existing-output "${paths[@]}" -o "$workspace/readability"
    score() { "$workspace/score" "$@"; }
    draw() { "$workspace/readability" "$@"; }
else
    score() { "$compiler" run --native --mem-stats "${paths[@]}" tools/score.tg -- "$@"; }
    draw() {
        "$compiler" run --native --mem-stats --features font-existing-output "${paths[@]}" tools/readability.tg -- "$@"
    }
fi

if [[ -n "$calibration" ]]; then
    score verify-optical-ui "$fonts" "$calibration"
    score verify-role-pixels "$fonts" "$calibration"
else
    score verify-optical-ui "$fonts"
    score verify-role-pixels "$fonts"
fi
score verify-compatible-bold "$fonts"
score verify-percent "$fonts"
score compatible-icons "$lucide" "$fonts/app"
draw locales "$preview" "$fonts" optical stress
draw jamo-coverage "$fonts"
draw canonical-labels "$preview" "$fonts"
draw console-preview "$preview" "$fonts"
draw label-layout "$preview" "$fonts"
draw cjk-coverage "$preview" "$fonts" data
draw icon-compat "$preview" "$lucide" "$fonts/app"
draw icon-sets "$preview" "$fonts/app"

(cd "$preview" && shasum -a 256 canonical-labels.bmp cjk-coverage.bmp console-optical.bmp icon-compatibility.bmp icon-sets.bmp label-layout.bmp locales-optical.bmp > PREVIEW-SHA256SUMS)
