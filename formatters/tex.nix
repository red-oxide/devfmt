# SPDX-FileCopyrightText: 2026 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

{
  config,
  lib,
  pkgs,
  ...
}:
{
  options.devfmt.tex.enable = lib.mkEnableOption "LaTeX (latexindent, then texfmt)";

  config.programs = lib.mkIf config.devfmt.tex.enable {
    latexindent = {
      enable = true;
      priority = 1;
      # latexindent writes indent.log, and backups when it changes a file,
      # into the directory it runs from, which leaves untracked files in the
      # repo. Point its cruft directory at a temporary one instead.
      package = pkgs.writeShellApplication {
        name = "latexindent";
        text = ''
          cruft=$(mktemp -d)
          trap 'rm -rf "$cruft"' EXIT
          ${lib.getExe pkgs.texlivePackages.latexindent} --cruft="$cruft/" "$@"
        '';
      };
    };
    texfmt = {
      enable = true;
      priority = 2;
    };
  };
}
