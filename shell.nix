let
  nixpkgs = fetchTarball "https://releases.nixos.org/nixpkgs/nixpkgs-26.11pre1023798.e1c1b84752fb/nixexprs.tar.xz";

  pkgs = import nixpkgs { };
in
pkgs.mkShell {
  packages = with pkgs; [
    bun
    svelte-language-server
  ];
}
