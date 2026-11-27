# SPDX-FileCopyrightText: 2026 Ryan Cao <hello@ryanccn.dev>
#
# SPDX-License-Identifier: Apache-2.0

{
  imports = [ ../shared ];

  things = {
    fish.enable = true;
    zsh.enable = true;
    starship.enable = true;

    vcs.enable = true;

    bat.enable = true;
    comma.enable = true;
    helix.enable = true;
    eza.enable = true;
    tealdeer.enable = true;
  };

  home.stateVersion = "26.05";
}
