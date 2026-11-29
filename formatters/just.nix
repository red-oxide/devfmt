# SPDX-FileCopyrightText: 2026 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

{ config, lib, ... }:
{
  options.devfmt.just.enable = lib.mkEnableOption "justfiles (`just --fmt`)" // {
    default = true;
  };

  config.programs.just.enable = lib.mkIf config.devfmt.just.enable true;
}
