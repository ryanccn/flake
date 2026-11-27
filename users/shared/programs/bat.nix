# SPDX-FileCopyrightText: 2025 Ryan Cao <hello@ryanccn.dev>
#
# SPDX-License-Identifier: Apache-2.0

{ lib, config, ... }: {
  options.things.bat = {
    enable = lib.mkEnableOption "things.bat";
  };

  config = lib.mkIf config.things.bat.enable {
    programs.bat = {
      enable = true;

      config = {
        style = "plain";
      };
    };
  };
}
