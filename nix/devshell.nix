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
            cargo-make
            ;
        };
        commands = [
          {
            category = "dev";
            name = "build";
            help = "build it";
            command = ''
              echo 'hello'
            '';
          }
        ];
      };
    };
}
