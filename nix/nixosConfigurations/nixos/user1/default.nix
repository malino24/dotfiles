{ inputs, lib, config, pkgs, ... }:
let
    importModules = import (inputs.self + "/nix/lib/modules/importModules.nix") { inherit lib; } [];

    unstableOverlay = final: prev:
    let
        unstable = import inputs.nixpkgs-unstable {
            system = prev.stdenv.hostPlatform.system;
            config = prev.config;
        };
    in
    {
        discord-unstable = unstable.discord;
        lutris-unstable = unstable.lutris;
    };
in
{
    home.stateVersion = "26.05";

    nixpkgs.config.allowUnfree = true;

    nixpkgs.overlays = [ unstableOverlay ];

    imports = importModules ./.;
}
