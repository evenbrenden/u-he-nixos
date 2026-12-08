let
  pkgs = import <nixpkgs> {};
  common = import ./common.nix;
  plugins = import ./plugins.nix;
in

builtins.mapAttrs (
  name: args: pkgs.callPackage common (args // { pluginName = "u-he-${name}"; })
) plugins
