#!/bin/sh
# Compiles the example, the template and all test decks, and fails if Typst
# reports an error or a warning. Run it from the `typst-touying-theme` directory:
#
#   sh tests/run.sh [--font-path <dir>]
#
# The fonts of the theme have to be installed, or their folder passed with
# `--font-path`. Extra arguments are passed on to `typst`. The PDFs go to
# `tests/out`.
set -u
cd "$(dirname "$0")/.." || exit 1
mkdir -p tests/out
status=0

# Runs a command; it passes if it succeeds and prints nothing.
check() {
  name=$1
  shift
  if output=$("$@" 2>&1) && [ -z "$output" ]; then
    echo "ok    $name"
  else
    echo "FAIL  $name"
    echo "$output"
    status=1
  fi
}

run() {
  name=$1
  shift
  check "$name" typst "$@"
}

deck() {
  out=$1
  src=$2
  shift 2
  run "$out" compile --root . "$src" "tests/out/$out.pdf" "$@"
}

deck example example/example.typ "$@"
for src in tests/*.typ; do
  deck "$(basename "$src" .typ)" "$src" "$@"
done
for ratio in 16-9 16-10 14-9 3-2 5-4; do
  deck "aspect-ratio-$ratio" tests/aspect-ratio.typ --input "aspect-ratio=$ratio" "$@"
done
deck beamer-parity-4-3 tests/beamer-parity.typ --input aspect-ratio=4-3 "$@"
deck overlays-handout tests/overlays.typ --input handout=true "$@"
deck notes-second-screen tests/notes.typ --input notes=right "$@"
# The theme must not break the tagging of the PDF.
deck accessibility-ua-1 tests/accessibility.typ --pdf-standard ua-1 "$@"

# The setup script, with a throwaway package directory, and a talk started
# from the template the way the README describes.
sandbox=$(mktemp -d)
trap 'rm -rf "$sandbox"' EXIT
check setup sh -c 'sh setup.sh --package-dir "$1/packages" >/dev/null' sh "$sandbox"
check init sh -c 'typst init --package-path "$1/packages" @local/touying-tueai "$1/talk" >/dev/null 2>&1' sh "$sandbox"
run template compile --package-path "$sandbox/packages" "$sandbox/talk/main.typ" tests/out/template.pdf "$@"

# Speaker notes in the format of pdfpc.
if typst eval --root . --in tests/notes.typ 'query(<pdfpc-file>).first().value' "$@" \
  >tests/out/notes.pdfpc 2>tests/out/notes.log && [ ! -s tests/out/notes.log ] \
  && grep -q '"pdfpcFormat":2' tests/out/notes.pdfpc; then
  echo "ok    notes.pdfpc"
else
  echo "FAIL  notes.pdfpc"
  cat tests/out/notes.log
  status=1
fi

exit $status
