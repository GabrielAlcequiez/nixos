{ pkgs, ... }:

{
  services = {
    desktopManager.plasma6.enable = true;

    displayManager.sddm = {
      enable = true;
      wayland.enable = true;
    };
  };

  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
  ];

  environment.plasma6.excludePackages = with pkgs.kdePackages; [
    kmail
    ktnef
    kontact
    merkuro
  ];
}
