# SPDX-FileCopyrightText: 2026 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

{ config, lib, ... }:
let
  cfg = config.devfmt;
in
{
  options.devfmt = {
    json.enable = lib.mkEnableOption "JSON and JSONC (deno fmt)" // {
      default = true;
    };
    yaml.enable = lib.mkEnableOption "YAML (deno fmt)" // {
      default = true;
    };
  };

  config.programs.deno = lib.mkMerge [
    (lib.mkIf cfg.json.enable {
      enable = true;
      includes = [
        "*.json"
        "*.jsonc"
      ];
    })
    (lib.mkIf cfg.yaml.enable {
      enable = true;
      includes = [
        "*.yaml"
        "*.yml"
      ];
    })
  ];
}
