{ inputs, lib, config, pkgs, ... }:
let
    importModules = import (inputs.self + "/nix/lib/modules/importModules.nix") { inherit lib; } [ ];
    autoImport = importModules ./.;
in
{
    imports = autoImport ++ [ inputs.driftwm.nixosModules.default ];
}
