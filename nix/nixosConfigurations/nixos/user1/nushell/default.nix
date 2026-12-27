{ config, pkgs, ... }:

{
    programs.nushell.enable = true;
    programs.nushell.loadSessionVariables = true;
}
