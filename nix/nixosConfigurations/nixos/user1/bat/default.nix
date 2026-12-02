{ config, pkgs, ... }:

{
    programs.bat.enable = true;

    home.shellAliases = {
        "bat" = "bat --color=auto --paging=never --style=plain";
    };
}
