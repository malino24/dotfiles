{ config, pkgs, ... }:

{
    home.shellAliases = {
        "grep" = "grep --color=auto";
        "ls" = "ls --color=auto";

        "cdp" = "cd $HOME/Programming";
        "clearf" = "printf \"\e[H\e[3J\"";
        "hg" = "history | grep";
        "list-users" = "getent passwd | awk -F: '$3 >= 1000 && $3 < 30000 { print $1 }'";
    };
}
