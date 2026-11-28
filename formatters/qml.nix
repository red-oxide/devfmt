# SPDX-FileCopyrightText: 2026 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

{ config, lib, ... }:
{
  options.devfmt.qml.enable = lib.mkEnableOption "QML (qmlformat)";

  config = lib.mkIf config.devfmt.qml.enable {
    programs.qmlformat.enable = true;
    # Qt module definition files: no formatter exists for them.
    settings.global.excludes = [ "**/qmldir" ];
  };
}
