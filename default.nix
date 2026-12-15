let
  pkgs = import (
    let
      locked = (builtins.fromJSON (builtins.readFile ./flake.lock)).nodes.nixpkgs.locked;
    in
    fetchTarball {
      url = "https://github.com/${locked.owner}/${locked.repo}/archive/${locked.rev}.tar.gz";
      sha256 = locked.narHash;
    }
  ) { };
  common = import ./common.nix;
  plugins = import ./plugins.nix;
in
builtins.mapAttrs (
  name: args: pkgs.callPackage common (args // { pluginName = "u-he-${name}"; })
) plugins
