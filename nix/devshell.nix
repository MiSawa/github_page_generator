{ inputs, ... }:
{
  imports = [ inputs.devshell.flakeModule ];
  perSystem =
    {
      pkgs,
      ...
    }:
    {
      devshells.default = {
        devshell.packages = builtins.attrValues {
          inherit (pkgs)
            gcc
            pkg-config
            rust-combined
            watchexec
            miniserve
            ;
        };
        commands = [
          {
            category = "dev";
            name = "generate-dev";
            help = "build the site into ./build";
            command = ''
              cd "$PRJ_ROOT"
              cargo run -- --source ./source --target ./build --global-values ./values.yaml "$@"
            '';
          }
          {
            category = "dev";
            name = "generate";
            help = "build the site into ./build (release mode)";
            command = ''
              generate-dev --release "$@"
            '';
          }
          {
            category = "dev";
            name = "generate-watch";
            help = "run generate-dev whenever ./source or ./values.yaml changes";
            command = ''
              cd "$PRJ_ROOT"
              exec watchexec --watch ./source --watch ./values.yaml -- generate-dev
            '';
          }
          {
            category = "dev";
            name = "serve";
            help = "serve ./build with miniserve";
            command = ''
              cd "$PRJ_ROOT"
              exec miniserve ./build "$@"
            '';
          }
          {
            category = "release";
            name = "generate-release";
            help = "generate and copy ./build into ./MiSawa.github.io (keeping dotfiles)";
            command = ''
              set -euo pipefail
              generate
              cd "$PRJ_ROOT"
              find ./MiSawa.github.io -mindepth 1 -maxdepth 1 ! -name '.*' -exec rm -r {} +
              cp -r ./build/. ./MiSawa.github.io/
            '';
          }
        ];
        # `dev:start` / `dev:stop` (replaces cargo-make's serve-watch)
        serviceGroups.dev = {
          description = "watch & serve";
          services = {
            watch.command = "generate-watch";
            serve.command = "serve";
          };
        };
      };
    };
}
