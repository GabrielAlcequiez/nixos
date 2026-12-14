{ configs, pkgs, ... }:

{

  imports = [
    ./shell.nix
  ];

  home.username = "gxbbab";
  home.homeDirectory = "/home/gxbbab";
  home.stateVersion = "26.11";

}
