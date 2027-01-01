# SPDX-FileCopyrightText: 2026 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

{ config, lib, ... }:
{
  options.devfmt.c.enable = lib.mkEnableOption "C and C++ (clang-tidy, then clang-format)";

  config = lib.mkIf config.devfmt.c.enable {
    # clang-tidy --fix can leave code clang-format would change, so it goes first.
    programs = {
      clang-tidy = {
        enable = true;
        priority = 1;
      };
      clang-format = {
        enable = true;
        priority = 2;
      };
    };

    # What clang-tidy checked by itself before LLVM 23, which has no checks on
    # until told and fails without any. Added to those in a .clang-tidy.
    settings.formatter.clang-tidy.options = [ "--checks=clang-diagnostic-*,clang-analyzer-*" ];
  };
}
