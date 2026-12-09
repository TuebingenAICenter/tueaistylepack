#!/bin/sh
# Links the Tübingen AI Center theme as the local Typst package
# `@local/touying-tueai`, on macOS and Linux. Afterwards a new talk is
# started from any folder with
#
#   typst init @local/touying-tueai my-talk
#
# The script also checks that Typst is new enough and knows the font
# families of the theme. Run it again after moving the repository.
# `sh setup.sh --uninstall` removes the link.
#
# Options:
#   --uninstall          remove the package link
#   --package-dir <dir>  use this as Typst's package directory
set -eu

theme=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
version=$(sed -n 's/^version = "\(.*\)"/\1/p' "$theme/typst.toml")

# Typst's package directory, unless TYPST_PACKAGE_PATH points elsewhere.
case $(uname -s) in
  Darwin) package_dir="$HOME/Library/Application Support/typst/packages" ;;
  *) package_dir="${XDG_DATA_HOME:-$HOME/.local/share}/typst/packages" ;;
esac
package_dir=${TYPST_PACKAGE_PATH:-$package_dir}

uninstall=false
while [ $# -gt 0 ]; do
  case $1 in
    --uninstall) uninstall=true ;;
    --package-dir) package_dir=${2:?--package-dir needs a directory}; shift ;;
    *) echo "unknown option: $1" >&2; exit 2 ;;
  esac
  shift
done

link="$package_dir/local/touying-tueai/$version"

# Never touch a real directory at the place of the link.
if [ -e "$link" ] && [ ! -L "$link" ]; then
  echo "$link exists and is not a link; remove it first." >&2
  exit 1
fi

if $uninstall; then
  if [ -L "$link" ]; then
    rm -f "$link"
    echo "Removed the package link $link"
  else
    echo "Nothing to remove: $link does not exist."
  fi
  exit 0
fi

# Typst 0.15 or newer.
if ! command -v typst >/dev/null 2>&1; then
  echo "Typst is not installed. Get it from https://typst.app (macOS: brew install typst)." >&2
  exit 1
fi
typst_version=$(typst --version 2>/dev/null | sed -n 's/^typst \([0-9][0-9]*\)\.\([0-9][0-9]*\).*/\1 \2/p')
if [ -z "$typst_version" ]; then
  echo "Cannot read the Typst version from: $(typst --version 2>&1)" >&2
  exit 1
fi
set -- $typst_version
if [ "$1" -eq 0 ] && [ "$2" -lt 15 ]; then
  echo "The theme needs Typst 0.15 or newer; this is $(typst --version)." >&2
  echo "Update it first (macOS: brew upgrade typst)." >&2
  exit 1
fi

mkdir -p "$(dirname "$link")"
rm -f "$link"
ln -s "$theme" "$link"
echo "Theme linked as @local/touying-tueai:$version"

# The fonts are not part of the repository. This only checks that Typst knows
# the families; it cannot tell Roboto Condensed from a regular Roboto.
fonts=$(typst fonts)
missing=false
for family in "Roboto" "Plus Jakarta Sans" "Roboto Mono"; do
  if ! printf '%s\n' "$fonts" | grep -qx "$family"; then
    if ! $missing; then
      echo
      echo "These font families are missing (Roboto stands for Roboto Condensed):"
      missing=true
    fi
    printf '  %s\n' "$family"
  fi
done
if $missing; then
  echo "Install them, on macOS with:"
  echo "  brew install --cask font-roboto-condensed font-roboto-mono font-plus-jakarta-sans"
fi

echo
echo "Start a talk with:"
echo "  typst init @local/touying-tueai my-talk"
echo "  cd my-talk && typst watch main.typ"
