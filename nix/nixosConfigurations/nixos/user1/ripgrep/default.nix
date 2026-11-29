{ config, pkgs, ... }:

{
    programs.ripgrep.enable = true;

    programs.ripgrep.arguments = [
        "--no-heading"
        "--line-number"
    ];

    systemd.user.sessionVariables.RIPGREP_CONFIG_PATH = "${config.xdg.configHome}/ripgrep/ripgreprc";
}
