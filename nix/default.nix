{ lib, ... }:
{
  imports = lib.mapAttrsToList (name: _: ./${name}) (
    lib.filterAttrs (
      name: type:
      name != "default.nix"
      && (lib.hasSuffix ".nix" name || (type == "directory" && builtins.pathExists ./${name}/default.nix))
    ) (builtins.readDir ./.)
  );
}
