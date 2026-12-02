{ config, pkgs, ... }:

{
    home.packages = with pkgs; [
        pkgs._7zz
        (pkgs.writeShellScriptBin "7z" ''
            exec ${pkgs._7zz}/bin/7zz "$@"
        '')
    ];
}
