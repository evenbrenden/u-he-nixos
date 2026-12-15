let
  revision = (builtins.fromJSON (builtins.readFile ./flake.lock)).nodes.nixpkgs.locked;
  pkgs_pinned = import (fetchTarball {
    url = "https://github.com/${revision.owner}/${revision.repo}/archive/${revision.rev}.tar.gz";
    sha256 = revision.narHash;
  }) { };
  common = import ./common.nix;
  plugins = import ./plugins.nix;
in

{
  pkgs ? pkgs_pinned
}:

builtins.mapAttrs (
  name: args: pkgs.callPackage common (args // { pluginName = "u-he-${name}"; })
) plugins
