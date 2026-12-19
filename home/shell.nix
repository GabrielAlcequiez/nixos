{ ... }:
{
  programs.git = {
    enable = true;
    settings = {
      user.name = "Gabriel Alcequiez";
      user.email = "gxbbab@gmail.com";
    };
  };

  programs.zsh = {
    enable = true;

    shellAliases = {
      btw = "echo I use NixOS btw";
      rbf = "nixos-rebuild switch --flake ~/nixos --sudo";
      sqlup = "docker-compose -f ~/dev/databases/sqlserver/docker-compose.yml up -d";
      sqlstop = "docker-compose -f ~/dev/databases/sqlserver/docker-compose.yml stop"; 
    };

  
  };
}
