# SPDX-FileCopyrightText: 2026 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

{ config, lib, ... }:
{
  options.devfmt.markdown.enable = lib.mkEnableOption "Markdown (mdformat)" // {
    default = true;
  };

  # mdformat only: deno fmt also handles Markdown, but pads table cells that
  # mdformat then strips again, so the two rewrote every table on every run.
  config.programs.mdformat.enable = lib.mkIf config.devfmt.markdown.enable true;
}
