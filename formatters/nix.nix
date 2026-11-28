# SPDX-FileCopyrightText: 2026 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

{ config, lib, ... }:
{
  options.devfmt.nix.enable =
    lib.mkEnableOption "Nix (deadnix, statix, nixf-diagnose, then nixfmt)"
    // {
      default = true;
    };

  config.programs = lib.mkIf config.devfmt.nix.enable {
    deadnix = {
      enable = true;
      priority = 1;
    };
    statix = {
      enable = true;
      priority = 2;
    };
    nixf-diagnose = {
      enable = true;
      priority = 3;
    };
    nixfmt = {
      enable = true;
      priority = 4;
    };
  };
}
