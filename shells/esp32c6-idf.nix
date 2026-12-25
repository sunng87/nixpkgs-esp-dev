{
  pkgs ? import <nixpkgs> {
    overlays = [ (import ../overlay.nix) ];

    # The Python library ecdsa is marked as insecure, but we need it for esptool.
    # See https://github.com/mirrexagon/nixpkgs-esp-dev/issues/109
    #
    # A predicate is used instead of `permittedInsecurePackages` because the exact
    # package name it requires embeds the Python and ecdsa versions (eg.
    # "python3.13-ecdsa-0.19.1"), which change with every nixpkgs upgrade.
    config.allowInsecurePredicate = pkg: (pkg.pname or "") == "ecdsa";
  },
}:

builtins.warn
  "[DEPRECATION WARNING] Chip specific shell will be removed starting ESP-IDF 6.0. Use esp-idf-full instead."

  pkgs.mkShell
  {
    name = "esp-idf-esp32c6-shell";

    buildInputs = with pkgs; [
      esp-idf-esp32c6
    ];
  }
