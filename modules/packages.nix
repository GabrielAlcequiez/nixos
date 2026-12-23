{ pkgs, ... }:

{
  programs.firefox.enable = true;

  environment.systemPackages = with pkgs; [
    vim
    wget
    neovim
    fastfetch
    btop
    ghostty
    git
    spotify
    teams-for-linux
    vscode
    docker-compose
    dbeaver-bin
    claude-code
    onlyoffice-desktopeditors
  ];
}