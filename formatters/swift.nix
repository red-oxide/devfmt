# SPDX-FileCopyrightText: 2026 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

{ config, lib, ... }:
{
  options.devfmt.swift.enable = lib.mkEnableOption "Swift (swift-format)";

  config.programs.swift-format.enable = lib.mkIf config.devfmt.swift.enable true;
}
