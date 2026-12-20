{ ... }:
{
  programs.git = {
    enable = true;
    settings = {
      user.name = "Gabriel Alcequiez";
      user.email = "214033266+galcequiez@users.noreply.github.com";
    };
  };

  programs.zsh = {
    enable = true;

    shellAliases = {
      rbf = "nixos-rebuild switch --flake ~/nixos --sudo";
      sqlup = "docker-compose -f ~/dev/databases/sqlserver/docker-compose.yml up -d";
      sqlstop = "docker-compose -f ~/dev/databases/sqlserver/docker-compose.yml stop"; 
    };

  
  };
}
