# SPDX-FileCopyrightText: 2026 Ryan Cao <hello@ryanccn.dev>
#
# SPDX-License-Identifier: Apache-2.0

{ inputs, ... }: {
  imports = [
    inputs.catppuccin.homeModules.catppuccin
    inputs.nix-index-database.homeModules.nix-index

    ./variables.nix
    ./catppuccin.nix
    ./fonts.nix

    ./apps/vscode.nix
    ./apps/ghostty.nix

    ./programs/bat.nix
    ./programs/comma.nix
    ./programs/direnv.nix
    ./programs/eza.nix
    ./programs/fish.nix
    ./programs/go.nix
    ./programs/helix.nix
    ./programs/rust.nix
    ./programs/starship.nix
    ./programs/tealdeer.nix
    ./programs/vcs.nix
    ./programs/zsh.nix
  ];

  programs.home-manager.enable = true;
  programs.bash.enable = true;
  xdg.enable = true;
}
