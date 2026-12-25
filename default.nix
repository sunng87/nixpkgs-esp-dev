{
  pkgs ? import <nixpkgs> {
    # The Python library ecdsa is marked as insecure, but we need it for esptool.
    # See https://github.com/mirrexagon/nixpkgs-esp-dev/issues/109
    #
    # A predicate is used instead of `permittedInsecurePackages` because the exact
    # package name it requires embeds the Python and ecdsa versions (eg.
    # "python3.13-ecdsa-0.19.1"), which change with every nixpkgs upgrade.
    config.allowInsecurePredicate = pkg: (pkg.pname or "") == "ecdsa";
  },
  lib ? pkgs.lib,
}:

lib.makeScope pkgs.newScope (self: import ./overlay.nix self self)
