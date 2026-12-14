# u-he-nixos

u-he Linux plugins read their resources (like fonts and images) from `~/.u-he/<Product>` and write their state (like licenses and settings) to the same directory at runtime. I haven't figured out how to patch that, so here's an impure u-he plugin installer for NixOS.

## Example usage

```
./install.sh diva
```

The plugin must be uninstalled manually.

## How it works

1. A derivation is built by auto-patching plugin binaries with a set of dependencies that are common to all the current plugins.
2. A plugin is installed to your home directory using the shipped installer.

Because it is not installed to your Nix store, you run the risk of dependencies being garbage collected. This can be worked around with e.g. `system.extraDependencies`.
