# SPDX-FileCopyrightText: 2026 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

{ config, lib, ... }:
{
  options.devfmt.html.enable = lib.mkEnableOption "HTML and Tera templates (djlint, which also lints)";

  config = lib.mkIf config.devfmt.html.enable {
    programs.djlint = {
      enable = true;
      includes = [ "*.html" ];
      lint = true;
    };
    settings.formatter.djlint.options = [ "--profile=tera" ];
  };
}
