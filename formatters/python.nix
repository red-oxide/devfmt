# SPDX-FileCopyrightText: 2026 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

{ config, lib, ... }:
{
  options.devfmt.python.enable = lib.mkEnableOption "Python (ruff check, then ruff format)";

  # ruff check --fix can rewrite code (unused imports, sorted imports), so it
  # runs before ruff format, which then has the last word on layout.
  config.programs = lib.mkIf config.devfmt.python.enable {
    ruff-check = {
      enable = true;
      priority = 1;
    };
    ruff-format = {
      enable = true;
      priority = 2;
    };
  };
}
