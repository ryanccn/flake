# SPDX-FileCopyrightText: 2025 Ryan Cao <hello@ryanccn.dev>
#
# SPDX-License-Identifier: Apache-2.0

{ lib, config, ... }: {
  options.things.eza = {
    enable = lib.mkEnableOption "things.eza";
  };

  config = lib.mkIf config.things.eza.enable {
    programs.eza = {
      enable = true;
      icons = "auto";
      extraOptions = [ "--all" ];
    };
  };
}
