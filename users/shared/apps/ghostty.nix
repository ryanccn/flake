# SPDX-FileCopyrightText: 2025 Ryan Cao <hello@ryanccn.dev>
#
# SPDX-License-Identifier: Apache-2.0

{
  lib,
  config,
  pkgs,
  ...
}:
{
  options.things.ghostty = {
    enable = lib.mkEnableOption "things.ghostty";
  };

  config = lib.mkIf config.things.ghostty.enable {
    programs.ghostty = {
      enable = true;
      package = null;

      settings = {
        theme = "Catppuccin ${lib.toSentenceCase config.catppuccin.flavor}";
        window-colorspace = "display-p3";
        auto-update-channel = "tip";

        font-family = "Ryan Term";
        font-size = 14;
        font-feature = [
          "-calt"
          "-dlig"
        ];

        adjust-cell-height = "25%";
        adjust-underline-position = 5;

        command = "${lib.getExe pkgs.fish} -l";

        # background-opacity = 0.9;
        # background-blur = "macos-glass-regular";
        macos-option-as-alt = true;
        macos-secure-input-indication = false;

        window-step-resize = true;
        window-padding-x = 15;
        window-padding-y = 15;

        keybind = [ "super+backspace=text:\\x15" ];
      };
    };
  };
}
