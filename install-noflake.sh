#! /usr/bin/env nix-shell
#! nix-shell -i bash -p bintools

set -euo pipefail

trap "rm -rf result build" EXIT

if [[ $# -ne 1 ]]; then
    echo "Usage: $0 [plugin]"
    echo
    echo "Available plugins:"
    nix-instantiate --eval --raw --expr 'builtins.concatStringsSep "\n" (builtins.attrNames (import ./plugins.nix))'
    echo
    exit 1
fi

nix-build -A "$1"
rm -rf build
cp -r result/. build
chmod -R +w build

./build/lib/install.sh
