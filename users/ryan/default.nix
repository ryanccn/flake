# SPDX-FileCopyrightText: 2025 Ryan Cao <hello@ryanccn.dev>
#
# SPDX-License-Identifier: Apache-2.0

{
  imports = [ ../shared ];

  things = {
    variables.doNotTrack = true;

    vscode.enable = true;
    ghostty.enable = true;

    fish.enable = true;
    zsh.enable = true;
    starship.enable = true;
    direnv.enable = true;

    rust.enable = true;
    go.enable = true;

    vcs.enable = true;
    vcs.enableSigning = true;

    bat.enable = true;
    comma.enable = true;
    helix.enable = true;
    eza.enable = true;
    tealdeer.enable = true;

    fonts.enable = true;
  };

  home.stateVersion = "24.11";
}
