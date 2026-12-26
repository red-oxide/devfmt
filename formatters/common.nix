# SPDX-FileCopyrightText: 2026 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

# Settings every repo gets, whichever languages it turns on.
_: {
  projectRootFile = "flake.nix";
  settings = {
    on-unmatched = "fatal";
    global.excludes = [
      "LICENSE"
      "LICENSE-*"
      # REUSE (https://reuse.software) keeps license texts here.
      "LICENSES/**"
      ".git"
      ".gitattributes"
      ".gitignore"
      # Images and other binary assets.
      "*.avif"
      "*.desktop"
      "*.gif"
      "*.ico"
      "*.jpeg"
      "*.jpg"
      "*.png"
      "*.svg"
      "*.webmanifest"
      # Tab-separated data: no formatter exists for it.
      "*.tsv"
      # systemd units and Podman Quadlets: no formatter exists for them.
      "*.container"
      "*.service"
      # Cloudflare Pages / Netlify routing files: no extension, no formatter.
      "**/_headers"
      "**/_redirects"
      "*.webp"
      "*.woff"
      "*.woff2"
      "*.patch"
      "**/.gitkeep"
      "secrets/**"
      # Kept whichever languages are on, since a file in a language that is
      # off has no formatter and would fail:
      # - Gradle writes its wrapper (`gradle wrapper`); it is kept as generated.
      "gradlew"
      "gradlew.bat"
      "gradle/wrapper/**"
      "gradle.properties"
      # - Qt module definition files: no formatter exists for them.
      "**/qmldir"
      # - Zola's XML templates (atom.xml, rss.xml, sitemap.xml) are Tera, not
      #   XML: xmllint cannot parse them, so they are kept as written.
      "templates/*.xml"
      "templates/**/*.xml"
      # tack (https://github.com/manic-systems/tack) writes these itself:
      # its resolver, its lock, and an ignore list for patched trees.
      ".tack/default.nix"
      ".tack/pins.lock.json"
      ".tack/.gitignore"
    ];
  };
}
