# SPDX-FileCopyrightText: 2026 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

{ config, lib, ... }:
{
  options.devfmt.qml.enable = lib.mkEnableOption "QML (qmlformat)";

  config.programs.qmlformat.enable = lib.mkIf config.devfmt.qml.enable true;
}
