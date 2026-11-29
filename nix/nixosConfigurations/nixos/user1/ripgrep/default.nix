{ config, pkgs, ... }:

{
    programs.ripgrep.enable = true;

    programs.ripgrep.arguments = [
        "--no-heading"
        "--line-number"
    ];
}
