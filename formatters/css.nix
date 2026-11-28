# SPDX-FileCopyrightText: 2026 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

{ config, lib, ... }:
{
  options.devfmt.css.enable = lib.mkEnableOption "CSS, SCSS and Sass (deno fmt)";

  config.programs.deno = lib.mkIf config.devfmt.css.enable {
    enable = true;
    includes = [
      "*.css"
      "*.sass"
      "*.scss"
    ];
  };
}
