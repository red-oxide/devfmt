# SPDX-FileCopyrightText: 2026 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

{ config, lib, ... }:
{
  options.devfmt.rust.enable = lib.mkEnableOption "Rust (rustfmt)";

  config.programs.rustfmt.enable = lib.mkIf config.devfmt.rust.enable true;
}
