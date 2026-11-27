# SPDX-FileCopyrightText: 2025 Ryan Cao <hello@ryanccn.dev>
#
# SPDX-License-Identifier: Apache-2.0

{
  pkgs,
  config,
  ...
}:
{
  nix.package = pkgs.nixVersions.latest;

  nix.registry = {
    n.to = {
      type = "indirect";
      id = "nixpkgs";
    };
  };

  nix.settings = {
    experimental-features = [
      "nix-command"
      "flakes"
    ];

    trusted-users = [ "ryan" ];
    sandbox = true;
    use-xdg-base-directories = true;
    warn-dirty = false;
  };

  environment.profiles = [
    "\${XDG_STATE_HOME}/nix/profile"
    "$HOME/.local/state/nix/profile"
  ];

  nixpkgs = {
    hostPlatform = "aarch64-darwin";

    overlays = [
      (_: prev: {
        comma = prev.comma.override { nix = config.nix.package; };
      })
    ];
  };

  environment.variables = {
    NIX_INSTALLER_DIAGNOSTIC_ENDPOINT = "";
  };
}
