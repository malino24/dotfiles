{ config, pkgs, ... }:

{
    programs.yazi.enable = true;
    programs.yazi.enableBashIntegration = true;
    programs.yazi.enableZshIntegration = true;
    programs.yazi.enableFishIntegration = true;
    programs.yazi.enableNushellIntegration = true;
}
