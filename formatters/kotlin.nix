# SPDX-FileCopyrightText: 2026 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

{ config, lib, ... }:
{
  options.devfmt.kotlin.enable = lib.mkEnableOption "Kotlin, including Gradle's Kotlin DSL (ktfmt)";

  # .kt and .kts, which includes Gradle's Kotlin DSL build scripts.
  config.programs.ktfmt.enable = lib.mkIf config.devfmt.kotlin.enable true;
}
