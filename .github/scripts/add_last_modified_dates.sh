#!/usr/bin/env bash
# Adds the date of the last change on the default branch to the front matter of each documentation page, so the template in
# docs/assets/overrides/sitemap.xml can use it as the last modified date. Requires the full Git history.
#
# This is the date of the merge rather than of the commit, as the scheduled IndexNow submission only includes pages from the
# last 7 days. Otherwise, a page that is committed before a scheduled run and merged after it may never be submitted.
#
# The script changes the Markdown files, so it's only intended for the workflows.

set -euo pipefail

git ls-files 'docs/*.md' ':!docs/README.md' | while read -r page; do
  sources=("$page")

  # The tag index is rendered from the front matter of all pages:
  if grep -q '<!-- material/tags -->' "$page"; then
    sources+=('docs/*.md' ':!docs/README.md')
  fi

  # API pages also change with the docstrings of their modules, e.g. "::: colorist.print.effect.MkDocstringsWrapper" is rendered from src/colorist/print/effect.py.
  # The identifier can be a module or an object inside it, so remove the last part until it matches a file:
  while read -r identifier; do
    module="$identifier"
    while [[ ! -f "src/${module//.//}.py" ]]; do
      if [[ "$module" != *.* ]]; then
        echo "Source file of $identifier in $page not found" >&2
        exit 1
      fi
      object="${module##*.}"
      module="${module%.*}"

      # Objects can be imported by the package, e.g. "::: colorist.ColorRGB" is rendered from src/colorist/model/foreground/rgb.py:
      package="src/${module//.//}/__init__.py"
      if [[ -f "$package" ]]; then
        import=$(OBJECT="$object" perl -0777 -ne 'print "$1\n" if /^from \.(?!$ENV{OBJECT} )(\w\S*) import (?:\([^)]*?|[^\n(]*?)\b$ENV{OBJECT}\b/m' "$package")
        module="$module${import:+.$import}"
      fi
    done
    sources+=("src/${module//.//}.py")
  done < <(perl -ne 'print "$1\n" if /^::: (\S+)/' "$page")

  lastmod=$(TZ=UTC git log -1 --first-parent --date=format-local:%Y-%m-%d --format=%cd -- "${sources[@]}")
  perl -i -pe '$_ .= "lastmod: '"$lastmod"'\n" if $. == 1 && /^---$/' "$page"
  if ! grep -q '^lastmod: ' "$page"; then
    echo "No front matter in $page to add the last modified date to" >&2
    exit 1
  fi
done
