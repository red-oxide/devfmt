# SPDX-FileCopyrightText: 2026 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

# Checks for devfmt itself, not part of the module other flakes import.
{ self, ... }:
{
  perSystem =
    { lib, pkgs, ... }:
    let
      # devfmt as a flake gets it, outside devfmt's own perSystem.treefmt.
      eval = self.lib.evalModule pkgs;
      defaults = (eval { }).config;
      # Every language turned on, so every formatter runs on the fixtures.
      everything = (eval { devfmt = lib.mapAttrs (_: _: { enable = true; }) defaults.devfmt; }).config;

      # Formatting `file` (written with `contents`) into a copy of `src` has to
      # fail because no formatter handles it.
      unmatched =
        name: wrapper: src: file: contents:
        pkgs.runCommandLocal name
          {
            nativeBuildInputs = [
              pkgs.gitMinimal
              wrapper
            ];
          }
          ''
            ${setupFrom src}
            cat > ${lib.escapeShellArg file} <<'EOF'
            ${contents}
            EOF
            git init --quiet
            git add .
            git commit --quiet -m init
            if treefmt --no-cache >"$TMPDIR/log" 2>&1; then
              cat "$TMPDIR/log"
              echo "treefmt accepted ${file}, which no formatter should handle" >&2
              exit 1
            fi
            cat "$TMPDIR/log"
            grep -q ${lib.escapeShellArg "no formatter for path.*${lib.escapeRegex file}"} "$TMPDIR/log"
            touch $out
          '';

      # The same setup treefmt-nix's own check uses: a writable copy of the
      # fixtures, committed to a fresh git repository so treefmt walks it the
      # way it walks a real project.
      setupFrom = src: ''
        export HOME=$TMPDIR
        cat > "$HOME/.gitconfig" <<EOF
        [user]
          name = Nix
          email = nix@localhost
        [init]
          defaultBranch = main
        EOF
        cp -r ${src} "$TMPDIR/project"
        chmod -R u+w "$TMPDIR/project"
        cd "$TMPDIR/project"
        export LANG=C.UTF-8 LC_ALL=C.UTF-8
      '';
    in
    {
      checks = {
        # One sample per supported language, already formatted, with every
        # language turned on: every formatter and linter has to run and leave
        # them unchanged, and leave no files behind (logs, backups). A nixpkgs bump that breaks or changes one
        # formatter fails here, before downstream repos.
        fixtures =
          pkgs.runCommandLocal "treefmt-fixtures"
            {
              nativeBuildInputs = [
                pkgs.gitMinimal
                everything.build.wrapper
              ];
            }
            ''
              ${setupFrom ./fixtures}
              git init --quiet
              git add .
              git commit --quiet -m init
              treefmt --no-cache
              status=$(git status --porcelain --untracked-files=all)
              if [ -n "$status" ]; then
                echo "$status"
                git --no-pager diff
                echo "treefmt changed the fixtures or left files behind" >&2
                exit 1
              fi
              touch $out
            '';

        # A file no formatter handles has to fail (`on-unmatched = "fatal"`).
        fixtures-unmatched =
          unmatched "treefmt-fixtures-unmatched" everything.build.wrapper ./fixtures
            "unmatched.devfmt-fixture"
            "unmatched";

        # Languages are off unless turned on: with only the defaults, a Rust
        # file is unmatched too.
        fixtures-language-off =
          # Only the project root marker, so off.rs is the one unmatched file.
          unmatched "treefmt-fixtures-language-off" defaults.build.wrapper
            (pkgs.writeTextDir "flake.nix" "{ outputs = _: { }; }\n")
            "off.rs"
            "fn main() {}";
      };
    };
}
