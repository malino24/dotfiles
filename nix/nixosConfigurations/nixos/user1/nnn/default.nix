{ config, pkgs, ... }:

{
    programs.nnn.enable = true;
    programs.nnn.enableBashIntegration = true;
    programs.nnn.enableZshIntegration = true;
    programs.nnn.enableFishIntegration = true;
    programs.nnn.quitcd = true;
}
