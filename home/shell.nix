{ ... }:
{
  programs.git = {
    enable = true;
    settings = {
      user.name = "Gabriel Alcequiez";
      user.email = "gxbbab@gmail.com";
    };
  };

  programs.bash = {
    enable = true;
    shellAliases = {
      btw = "echo I use NixOS btw";
      rbf = "sudo nixos-rebuild switch --flake ~/nixos33-dotfiles";
    };
  };
}
