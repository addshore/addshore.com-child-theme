#!/bin/sh
set -eu

cd "$(dirname "$0")/.."
export LC_ALL=C
set -- css/[0-9][0-9]-*.css
if [ ! -f "$1" ]; then
    printf '%s\n' 'No numbered CSS files found.' >&2
    exit 1
fi

mkdir -p dist
tmp=$(mktemp dist/.additional-css.XXXXXX)
trap 'rm -f "$tmp"' EXIT HUP INT TERM
{
    for file do
        [ -s "$file" ] || { printf 'Empty CSS file: %s\n' "$file" >&2; exit 1; }
        cat "$file"
        printf '\n'
    done
} > "$tmp"
mv "$tmp" dist/additional.css
printf '%s\n' 'Built dist/additional.css'
