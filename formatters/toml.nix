# SPDX-FileCopyrightText: 2026 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

{ config, lib, ... }:
{
  options.devfmt.toml.enable = lib.mkEnableOption "TOML (taplo)" // {
    default = true;
  };

  config = lib.mkIf config.devfmt.toml.enable {
    programs.taplo.enable = true;
    # Added after treefmt-nix's own `format` subcommand.
    settings.formatter.taplo.options = [
      "-o"
      "align_entries=true"
      "-o"
      "reorder_keys=true"
    ];
  };
}
