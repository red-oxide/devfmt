# SPDX-FileCopyrightText: 2026 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

{ config, lib, ... }:
{
  options.devfmt.xml.enable = lib.mkEnableOption "XML and Apple property lists (xmllint)";

  config = lib.mkIf config.devfmt.xml.enable {
    programs.xmllint.enable = true;
    # Apple's property lists (Info.plist, entitlements, privacy manifests) are
    # XML too. Added to the formatter's includes, which merge, rather than set
    # through `programs.xmllint.includes`, which would replace its defaults.
    settings.formatter.xmllint.includes = [
      "*.entitlements"
      "*.plist"
      "*.xcprivacy"
    ];

  };
}
