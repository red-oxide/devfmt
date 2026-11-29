# SPDX-FileCopyrightText: 2026 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

{ config, lib, ... }:
{
  options.devfmt.c.enable = lib.mkEnableOption "C and C++ (clang-tidy, then clang-format)";

  config.programs = lib.mkIf config.devfmt.c.enable {
    # clang-tidy --fix can leave code clang-format would change, so it goes first.
    clang-tidy = {
      enable = true;
      priority = 1;
    };
    clang-format = {
      enable = true;
      priority = 2;
    };
  };
}
