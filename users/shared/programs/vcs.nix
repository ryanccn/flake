# SPDX-FileCopyrightText: 2025 Ryan Cao <hello@ryanccn.dev>
#
# SPDX-License-Identifier: Apache-2.0

{
  pkgs,
  lib,
  config,
  ...
}:
let
  utc =
    pkg:
    pkgs.symlinkJoin {
      inherit (pkg) pname version meta;
      paths = [ pkg ];

      nativeBuildInputs = [ pkgs.makeBinaryWrapper ];

      postBuild = ''
        wrapProgram $out/bin/${pkg.meta.mainProgram} \
          --set TZ UTC
      '';
    };

  git = utc pkgs.gitMinimal;
  jujutsu = utc pkgs.jujutsu;

  shared = {
    user = {
      name = "Ryan Cao";
      email = "hello@ryanccn.dev";
    };

    signing = {
      key = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIM4VfgP5+HdCmM/VpTcW8jLKLyR8s0qqoIDXv7iTnWlR";
      program = "/Applications/1Password.app/Contents/MacOS/op-ssh-sign";
    };
  };
in
{
  options.things.vcs = {
    enable = lib.mkEnableOption "things.vcs";
    enableSigning = lib.mkEnableOption "things.vcs.enableSigning";
  };

  config = lib.mkIf config.things.vcs.enable {
    programs.git = {
      enable = true;
      package = git;

      ignores = [
        ".DS_Store"
        ".direnv/"
        ".vscode/"
        ".zed/"
        ".idea/"
      ];

      signing = lib.mkIf config.things.vcs.enableSigning {
        format = "ssh";
        key = shared.signing.key;
        signer = shared.signing.program;
        signByDefault = true;
      };

      settings = {
        inherit (shared) user;

        init.defaultBranch = "main";

        column.ui = "auto";
        log.date = "iso";
        merge.conflictStyle = "zdiff3";

        diff.algorithm = "histogram";
        diff.colorMoved = "plain";
        diff.mnemonicPrefix = true;
        diff.renames = true;

        fetch.prune = true;
        fetch.pruneTags = true;
        fetch.all = true;

        branch.sort = "-committerdate";
        tag.sort = "version:refname";

        push.autoSetupRemote = true;
        transfer.fsckObjects = true;
      };
    };

    programs.gh = {
      enable = true;
      gitCredentialHelper.enable = true;
    };

    programs.jujutsu = {
      enable = true;
      package = jujutsu;

      settings = {
        inherit (shared) user;

        signing = lib.optionalAttrs config.things.vcs.enableSigning {
          behavior = "drop";
          backend = "ssh";
          key = shared.signing.key;
          backends.ssh.program = shared.signing.program;
        };

        revsets = {
          git-sign-on-push = if config.things.vcs.enableSigning then "~signed() & mine()" else "none()";
        };

        ui = {
          default-command = "status";
          pager = "less -FRK";
        };
      };
    };
  };
}
