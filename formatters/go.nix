# SPDX-FileCopyrightText: 2026 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

{
  config,
  lib,
  pkgs,
  ...
}:
{
  options.devfmt.go.enable = lib.mkEnableOption "Go (goimports, gofumpt, then golangci-lint)";

  # gofumpt is a stricter gofmt, so gofmt itself is not run. goimports adds and
  # removes imports and formats the gofmt way, then gofumpt tightens that.
  config.programs = lib.mkIf config.devfmt.go.enable {
    goimports = {
      enable = true;
      priority = 1;
    };
    gofumpt = {
      enable = true;
      priority = 2;
    };
    golangci-lint = {
      enable = true;
      priority = 3;
      # golangci-lint loads packages through the `go` command, which is not
      # on PATH in `nix flake check`'s sandbox (or for anyone without Go
      # installed). Use the Go it was built with.
      package = pkgs.symlinkJoin {
        name = "golangci-lint-with-go";
        paths = [ pkgs.golangci-lint ];
        nativeBuildInputs = [ pkgs.makeWrapper ];
        postBuild = ''
          wrapProgram $out/bin/golangci-lint \
            --prefix PATH : ${lib.makeBinPath [ (pkgs.golangci-lint.go or pkgs.go) ]}
        '';
        meta.mainProgram = "golangci-lint";
      };
    };
  };
}
