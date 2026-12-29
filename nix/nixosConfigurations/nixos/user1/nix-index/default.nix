{ inputs, config, pkgs, ... }:

{
    home.packages = [
        inputs.nix-index.packages.${pkgs.stdenv.hostPlatform.system}.default
    ];
}
