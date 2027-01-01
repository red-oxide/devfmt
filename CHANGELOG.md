<!--
SPDX-FileCopyrightText: 2026 Chris Palmer <chris@red-oxide.org>
SPDX-License-Identifier: MIT
-->

# Changelog

All notable changes to devfmt are recorded here. The format is based on
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

Versions are CalVer, `YY.MINOR.PATCH`: the major number is the two-digit year.
Routine pin updates are left out.

## Unreleased

### Added

- A `python` language (off by default): `ruff check --fix`, then
  `ruff format`.

- systemd units (`*.service`) and Podman Quadlets (`*.container`) are left
  alone. They have no formatter, so a repo with one failed.

- Tab-separated data (`*.tsv`) is left alone too, for the same reason.

### Changed

- **Breaking:** languages are opt-in. Each one is a `devfmt.<name>.enable`
  option (`perSystem.treefmt.devfmt.<name>.enable` in flake-parts). Nix, shell,
  just, TOML, Markdown, JSON and YAML stay on by default; C, CSS, Go, HTML,
  Kotlin, QML, Rust, Swift, LaTeX and XML are off, so a repo no longer downloads
  formatters it doesn't use. A repo with files in a language that is now off
  fails `nix fmt` until it turns that language on.

- The formatter setup is a plain treefmt-nix module, in `formatters/` (was
  `nix/`). The flake-parts module imports it through
  `perSystem.treefmt.imports`.

- Formatters that share a file type run in a set order: clang-tidy before
  clang-format, goimports before gofumpt before golangci-lint, and latexindent
  before texfmt.

- devfmt pins its inputs with [tack](https://github.com/manic-systems/tack)
  (`.tack/pins.toml`) instead of flake inputs, and has no `flake.lock`. Flakes
  using devfmt no longer need `devfmt.inputs.nixpkgs.follows`, and Nix warns
  about it now that there's no such input; drop the line. Nothing else changes
  for them: the treefmt wrapper is the same derivation as before.

- nixfmt-rs is built from its `nix/package.nix` with the calling flake's `pkgs`,
  instead of through its flake. Same result as the old `follows`, but without
  devfmt's nixpkgs.

- import-tree and nixfmt-rs follow their release tags through tack, so the daily
  update moves them to a new release.

### Removed

- gofmt. gofumpt already formats everything the way gofmt does, and more
  strictly.

- deno fmt on Markdown. It padded table cells that mdformat then stripped again,
  so the two rewrote every Markdown table on every run; mdformat's output was
  what stuck, and still is.

- The weekly "Check pinned inputs" workflow and `scripts/pinned-inputs.sh`: the
  daily `tack update` follows release tags itself. `just outdated` runs
  `tack look`.

### Fixed

- clang-tidy failed with "no checks enabled" from LLVM 23 on, which no longer
  has any checks on by default. devfmt now turns on the ones it used to have.

- taplo was passed a stray `fmt` argument after its `format` subcommand.

### Added

- `treefmtModules.default`, the formatter setup as a treefmt-nix module, and
  `lib.evalModule pkgs module`, for flakes that don't use flake-parts.

- A `fixtures-language-off` check: with only the defaults, a Rust file is
  unmatched.

- A default `devShells.<system>.default` (the treefmt wrapper and `just`), so
  `nix develop` and direnv's `use flake` work in every repo. A repo's own
  `devShells.default` replaces it.

- tack's generated files (`.tack/default.nix`, `.tack/pins.lock.json`,
  `.tack/.gitignore`) are excluded from formatting, so repos that pin with tack
  pass the format check. `.tack/pins.toml` is still formatted.

- devfmt has its own `.envrc`.

- The repo is [REUSE](https://reuse.software)-compliant: SPDX headers on every
  file, license texts under `LICENSES/`, and a `reuse` flake check.

## [26.0.0] - 2026-11-22

The first tagged release. Pin it with `github:red-oxide/devfmt/v26.0.0`. Changes
before it are listed by date.

### 2026-11-22

#### Added

- CI: `nix flake check` runs on pushes to master and on pull requests.
- Fixture tests: `tests/fixtures` holds one formatted sample per supported
  language, and the `fixtures` check fails if treefmt changes any of them. A
  second check, `fixtures-unmatched`, makes sure a file no formatter handles
  still fails.
- A weekly workflow opens an issue when an input pinned to a release tag
  (import-tree, nixfmt-rs) has a newer release, and `just outdated` lists them.

#### Fixed

- latexindent no longer leaves `indent.log` (or `.bak` backups) in the repo; it
  writes them to a temporary directory. The `fixtures` check now also fails if a
  formatter leaves any file behind.
- golangci-lint gets Go on its PATH. Without it, Go files failed
  `nix flake check` (and `nix fmt` where Go isn't installed) with "go command
  required, not found". Found by the new fixture tests.

#### Changed

- The flake description is "One treefmt setup for all my repos" instead of "My
  flake setup".
- import-tree is updated from v0.2.0 to v0.3.0. `lib.importTree dir` now returns
  the module function itself rather than `{ imports = [ … ]; }`; both work in
  `imports`.

### 2026-11-12

#### Added

- Apple privacy manifests (`PrivacyInfo.xcprivacy`) are formatted with xmllint,
  like the other property lists. They used to fail `nix fmt` with "no formatter
  for path".

#### Changed

- Web app manifests (`*.webmanifest`) and static-host routing files
  (`_redirects`, `_headers`) are skipped. They used to fail `nix fmt` with "no
  formatter for path".

### 2026-11-11

#### Added

- Apple property lists (`*.plist`, `*.entitlements`) are formatted with xmllint.
  A macOS entitlements file used to fail `nix fmt` with "no formatter for path".

### 2026-11-09

#### Added

- Kotlin (`.kt` and `.kts`, including Gradle build scripts) is formatted with
  ktfmt. The Gradle wrapper (`gradlew`, `gradlew.bat`, `gradle/wrapper/**`) and
  `gradle.properties` are excluded.

### 2026-11-07

#### Added

- Swift is formatted with swift-format.
- More binary assets are excluded from formatting: `*.avif`, `*.gif`, `*.ico`,
  `*.jpeg`, `*.webp`, `*.woff` and `*.woff2`. A WebP image used to fail
  `nix fmt` with "no formatter for path".
- `LICENSES/**` is excluded, so REUSE license texts stay verbatim.
- justfile with `check`, `fmt`, `fmt-check`, `show`, `update`, `update-input`
  and `verify` recipes.
- README.

### 2026-11-01

#### Fixed

- nixfmt-rs follows devfmt's nixpkgs and treefmt-nix, so flakes using devfmt
  lock one nixpkgs instead of three and don't build a second Rust toolchain.

### 2026-10-17 to 2026-10-19

#### Added

- `**/qmldir` is excluded from formatting.
- Flake inputs are updated by a scheduled workflow.

### 2026-10-12

- Initial release: a flake-parts module on treefmt-nix with formatters and
  linters for each language, a fatal `on-unmatched` rule, deno for web formats,
  `LICENSE-*` and other common excludes, and re-exported inputs.

[26.0.0]: https://github.com/red-oxide/devfmt/releases/tag/v26.0.0
