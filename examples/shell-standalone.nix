# A standalone shell definition that downloads and uses packages from `nixpkgs-esp-dev` automatically.

let
  nixpkgs-esp-dev = builtins.fetchGit {
    url = "https://github.com/mirrexagon/nixpkgs-esp-dev.git";

    # Optionally pin to a specific commit of `nixpkgs-esp-dev`.
    # rev = "<commit hash>";
  };

  pkgs = import <nixpkgs> {
    overlays = [ (import "${nixpkgs-esp-dev}/overlay.nix") ];

    # The Python library ecdsa is marked as insecure, but we need it for esptool.
    # See https://github.com/mirrexagon/nixpkgs-esp-dev/issues/109
    #
    # A predicate is used instead of `permittedInsecurePackages` because the exact
    # package name it requires embeds the Python and ecdsa versions (eg.
    # "python3.13-ecdsa-0.19.1"), which change with every nixpkgs upgrade.
    config.allowInsecurePredicate = pkg: (pkg.pname or "") == "ecdsa";
  };
in
pkgs.mkShell {
  name = "esp-project";

  buildInputs = with pkgs; [
    esp-idf-full
  ];
}
