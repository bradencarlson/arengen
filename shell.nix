let
  nixpkgs = fetchTarball "https://github.com/NixOS/nixpkgs/archive/58e53358af19e473a0a55e705e06bcd553336db3.tar.gz";
  pkgs = import nixpkgs { config = {}; overlays = []; };
in

pkgs.mkShellNoCC {
  packages = with pkgs; [
    rustc
    cargo
    swayimg
    graphviz
  ];

  shellHook = ''
    alias crf="cargo run --features filetypes --" && \
    alias ctf="cargo test --features filetypes"
  '';
}
