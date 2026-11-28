# SPDX-FileCopyrightText: 2026 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

{ config, lib, ... }:
{
  options.devfmt.shell.enable =
    lib.mkEnableOption "shell scripts and fish (shellcheck, fish_indent)"
    // {
      default = true;
    };

  config.programs = lib.mkIf config.devfmt.shell.enable {
    shellcheck.enable = true;
    fish_indent.enable = true;
  };
}
