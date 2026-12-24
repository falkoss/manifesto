#!/bin/sh
# SPDX-License-Identifier: AGPL-3.0-or-later
# Sets the manifesto in English (manifesto.md, the original) and its translations (manifesto.<language>.md):
# X.md → X.typ (pandoc, template/pandoc.typ) → X.pdf (typst, template/manifesto.typ). The Markdown stays the only
# source. The footer shows the status from the front matter, the date of the last commit (or of the file, if it has
# uncommitted changes) and the short hash of the content.
# Needs pandoc and typst (without them, nix is used). Adapted from falkoss/ideas.
set -eu
cd "$(dirname "$0")"
if command -v typst >/dev/null 2>&1; then TYPST="typst"; else TYPST="nix run nixpkgs#typst --"; fi
if command -v pandoc >/dev/null 2>&1; then PANDOC="pandoc"; else PANDOC="nix run nixpkgs#pandoc --"; fi

for doc in manifesto manifesto.de manifesto.eo; do
  rev=$(git hash-object "$doc.md" | cut -c1-7)
  if git ls-files --error-unmatch "$doc.md" >/dev/null 2>&1 && git diff --quiet HEAD -- "$doc.md"; then
    date=$(git log -1 --format=%cs -- "$doc.md")
  else
    date=$(date -r "$doc.md" +%F)
  fi
  stamp=$(python3 -c 'import datetime,sys; print(int(datetime.datetime.fromisoformat(sys.argv[1]).replace(tzinfo=datetime.timezone.utc).timestamp()))' "$date")

  $PANDOC --from gfm+yaml_metadata_block --to typst --wrap=preserve --template template/pandoc.typ \
    -V src="$doc.typ" -V stand="$date" -V rev="$rev" --output "$doc.typ" "$doc.md"
  $TYPST compile --root . --font-path template/fonts --ignore-system-fonts --creation-timestamp "$stamp" \
    "$doc.typ" "$doc.pdf"
  echo "$doc.typ, $doc.pdf"
done
