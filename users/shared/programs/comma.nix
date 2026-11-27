# SPDX-FileCopyrightText: 2026 Ryan Cao <hello@ryanccn.dev>
#
# SPDX-License-Identifier: Apache-2.0

{ lib, config, ... }: {
  options.things.comma = {
    enable = lib.mkEnableOption "things.comma";
  };

  config = lib.mkIf config.things.comma.enable {
    programs.nix-index.enable = true;
    programs.nix-index-database.comma.enable = true;
  };
}
