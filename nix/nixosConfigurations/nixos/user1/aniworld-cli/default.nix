{ inputs, config, pkgs, ... }:

{
    home.packages = [
        inputs.aniworld-cli.packages.${pkgs.stdenv.hostPlatform.system}.default
    ];
}
