#!/usr/bin/env bash
# Downloads the SRAM packages listed in manifest.tsv into this folder, checks their sha256 and
# extracts them to <macro>/{lef,lib,verilog,doc,power}. Needs curl, sha256sum and tar.
set -euo pipefail
cd "$(dirname "$(readlink -f "$0")")"
grep -v '^#' manifest.tsv | while IFS=$'\t' read -r name _ _ _ _ _ _ _ _ _ _ _ sha url; do
    [ -f "$name.tar.gz" ] || curl -sSLf -o "$name.tar.gz" "$url"
    echo "$sha  $name.tar.gz" | sha256sum -c --quiet
    [ -d "$name" ] || tar xzf "$name.tar.gz"
done
