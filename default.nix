{
  nix,
  writeShellScriptBin
}
:
writeShellScriptBin
  "puh"
  ''
  PATH=
  set \
    -o errexit \
    -o nounset \
    -o pipefail
  shopt -s shift_verbose

  if (( $# != 2 ))
  then
    echo "Usage: ''${0##*/} <name in fetchurl> <url in fetchurl>"
    exit 1
  fi

  ${nix}/bin/nix-hash --type sha512 --to-sri "$(${nix}/bin/nix-prefetch-url --name "$1" --type sha512 "$2" 2>/dev/null)"
  ''
