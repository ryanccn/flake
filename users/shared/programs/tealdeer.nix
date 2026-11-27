# SPDX-FileCopyrightText: 2025 Ryan Cao <hello@ryanccn.dev>
#
# SPDX-License-Identifier: Apache-2.0

{ lib, config, ... }: {
  options.things.tealdeer = {
    enable = lib.mkEnableOption "things.tealdeer";
  };

  config = lib.mkIf config.things.tealdeer.enable {
    programs.tealdeer = {
      enable = true;
      enableAutoUpdates = false;
      settings = {
        display.compact = true;
      };
    };
  };
}
