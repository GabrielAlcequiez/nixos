{ configs, pkgs, ... }:

{

  imports = [
    ./shell.nix
    ./nixcord.nix
    ./noctalia.nix
    ./umbriel.nix
    ./helium.nix
  ];

  home.username = "gxbbab";
  home.homeDirectory = "/home/gxbbab";
  home.stateVersion = "26.11";

}
