{ inputs,  ...}:
{
  imports = [ inputs.nixcord.homeModules.nixcord ];

  programs.nixcord = {
    enable = true;

    equibop = {
      enable = true;
    };

    discord.equicord.enable = true;

    config = {
      themeLinks = [
        https://capnkitten.github.io/BetterDiscord/Themes/Translucence/css/source.css
      ];

      plugins = {
        fakeNitro.enable = true;
      };
    };
  };
}