{ configs, pkgs, ... }:

{

  imports = [
    ./shell.nix
    ./nixcord.nix
    ./helium.nix
    ./claude-desktop.nix
  ];

  home.username = "gxbbab";
  home.homeDirectory = "/home/gxbbab";
  home.stateVersion = "26.11";

}
