# SPDX-FileCopyrightText: 2026 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

{ config, lib, ... }:
{
  options.devfmt.kotlin.enable = lib.mkEnableOption "Kotlin, including Gradle's Kotlin DSL (ktfmt)";

  config = lib.mkIf config.devfmt.kotlin.enable {
    # .kt and .kts, which includes Gradle's Kotlin DSL build scripts.
    programs.ktfmt.enable = true;

    # Gradle writes its wrapper (`gradle wrapper`); it is kept as generated.
    settings.global.excludes = [
      "gradlew"
      "gradlew.bat"
      "gradle/wrapper/**"
      "gradle.properties"
    ];
  };
}
