{ pkgs, ... }:

{
  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
    localNetworkGameTransfers.openFirewall = true;
  };

  # Uso en Steam: opciones de lanzamiento -> gamemoderun %command%
  programs.gamemode.enable = true;
}
