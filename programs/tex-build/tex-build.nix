{pkgs ? import <nixpkgs> {}}:
pkgs.writeShellApplication {
  name = "tex-build";
  runtimeInputs = with pkgs; [
    texliveFull
  ];
  text = builtins.readFile ./tex-build.sh;
}
