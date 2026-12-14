{
  config,
  lib,
  pkgs,
  ...
}: let
  cfg = config.dotfiles.shell.yazi;
in {
  options.dotfiles.shell.yazi.enable =
    lib.mkEnableOption "yazi terminal file manager";

  config = lib.mkIf cfg.enable {
    packages = with pkgs; [
      yazi
      ffmpeg
      p7zip
      jq
      poppler
      fd
      ripgrep
      imagemagick
      trash-cli
      ouch
      mediainfo
    ];

    rum.programs.yazi = {
      enable = cfg.enable;
      settings = {
        mgr.linemode = "size";
        opener.edit = [
          {
            run = "$TERMINAL -e $EDITOR %s";
            orphan = true;
            desc = "$EDITOR";
            for = "unix";
          }
        ];
        plugin.prepend_fetcher = [
          {
            id = "git";
            url = "*";
            run = "git";
          }
          {
            id = "git";
            url = "*/";
            run = "git";
          }
        ];
        plugin.prepend_previewers = [
          {
            mime = "application/{*zip,tar,bzip2,7z*,rar,xz,zstd,java-archive}";
            run = "ouch";
          }
          {
            mime = "{audio,video,image}/*";
            run = "mediainfo";
          }
          {
            mime = "application/subrip";
            run = "mediainfo";
          }
          {
            mime = "application/postscript";
            run = "mediainfo";
          }
          {
            url = "*.csv";
            run = "rich-preview";
          }
          {
            url = "*.md";
            run = "rich-preview";
          }
          {
            url = "*.rst";
            run = "rich-preview";
          }
          {
            url = "*.ipynb";
            run = "rich-preview";
          }
          {
            url = "*.json";
            run = "rich-preview";
          }
        ];
        plugin.prepend_preloaders = [
          {
            mime = "{audio,video,image}/*";
            run = "mediainfo";
          }
          {
            mime = "application/subrip";
            run = "mediainfo";
          }
          {
            mime = "application/postscript";
            run = "mediainfo";
          }
        ];
      };
      keymap.mgr.prepend_keymap = [
        {
          on = "<C-y>";
          run = ["plugin wl-clipboard"];
        }
        {
          on = ["R" "b"];
          run = "plugin recycle-bin";
          desc = "Open recycle bin";
        }
        {
          on = "M";
          run = "plugin mount";
        }
        {
          on = ["g" "i"];
          run = "plugin gitui";
          desc = "run gitui";
        }
        {
          on = ["g" "j"];
          run = "plugin jjui";
          desc = "run jjui";
        }
        {
          on = ["C"];
          run = "plugin ouch";
          desc = "Compress with ouch";
        }
      ];
    };

    files.".config/yazi/plugins/full-border.yazi".source = "${pkgs.yaziPlugins.full-border}";
    files.".config/yazi/plugins/git.yazi".source = "${pkgs.yaziPlugins.git}";
    files.".config/yazi/plugins/gitui.yazi".source = "${pkgs.yaziPlugins.gitui}";
    files.".config/yazi/plugins/jjui.yazi".source = "${pkgs.yaziPlugins.jjui}";
    files.".config/yazi/plugins/mediainfo.yazi".source = "${pkgs.yaziPlugins.mediainfo}";
    files.".config/yazi/plugins/rich-preview.yazi".source = "${pkgs.yaziPlugins.rich-preview}";
    files.".config/yazi/plugins/mount.yazi".source = "${pkgs.yaziPlugins.mount}";
    files.".config/yazi/plugins/ouch.yazi".source = "${pkgs.yaziPlugins.ouch}";
    files.".config/yazi/plugins/recycle-bin.yazi".source = "${pkgs.yaziPlugins.recycle-bin}";
    files.".config/yazi/plugins/starship.yazi".source = "${pkgs.yaziPlugins.starship}";

    files.".config/yazi/init.lua".text = ''
      require("full-border"):setup()
      require("recycle-bin"):setup()
      require("starship"):setup()
      th.git = th.git or {}
      th.git.modified = ui.Style():fg("blue")
      th.git.deleted = ui.Style():fg("red"):bold()
      require("git"):setup {
        type = ui.Border.ROUNDED,
      }
    '';
  };
}
