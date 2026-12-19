{ pkgs, ... }:

{
  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
    localNetworkGameTransfers.openFirewall = true;

    # Steam corre en un entorno FHS aislado: sin esto no encuentra el tema de
    # cursor de Plasma y muestra el cursor genérico
    extraPackages = [ pkgs.kdePackages.breeze ];
  };

  # Uso en Steam: opciones de lanzamiento -> gamemoderun %command%
  programs.gamemode.enable = true;
}
