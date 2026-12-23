{
  config,
  lib,
  ...
}: let
  cfg = config.dotfiles.desktop.discord;
in {
  options.dotfiles.desktop.discord = {
    enable = lib.mkEnableOption "Sunbird Discord client (Phoenix)";
  };

  config = lib.mkIf cfg.enable {
    programs.nixcord = {
      enable = true;
      discord.phoenix = {
        enable = true;
        clientMod = "sunbird";
      };
      config.plugins.sunbird = {
        better-folders.enable = true;
        fakenitro.enable = true;
        fix-embeds.enable = true;
        gif-provider-switcher.enable = true;
        horizontal-server-list = {
          enable = true;
          position = "bottom";
        };
        member-count.enable = true;
        no-ads.enable = true;
        notification-volume = {
          enable = true;
          volume = 33.0;
        };
      };
    };
  };
}
