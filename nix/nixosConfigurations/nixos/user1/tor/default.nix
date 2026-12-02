{ config, pkgs, ... }:

{
    # https://www.blackarch.org
    home.packages = with pkgs; [
        tor
        torctl
        tor-browser
    ];
}
