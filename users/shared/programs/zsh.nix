# SPDX-FileCopyrightText: 2025 Ryan Cao <hello@ryanccn.dev>
#
# SPDX-License-Identifier: Apache-2.0

{ config, lib, ... }:
{
  options.things.zsh = {
    enable = lib.mkEnableOption "things.zsh";
  };

  config = lib.mkIf config.things.zsh.enable {
    programs.zsh = {
      enable = true;
      dotDir = "${config.xdg.configHome}/zsh";
    };
  };
}
