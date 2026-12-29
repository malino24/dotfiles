{ config, pkgs, ... }:

{
    home.packages = with pkgs; [ walker elephant ];

    systemd.user.services.elephant = {
        Unit = {
            Description = "Elephant (Backend für Walker)";
            PartOf = [ "graphical-session.target" ];
            After = [ "graphical-session.target" ];
        };

        Service = {
            ExecStart = "${pkgs.elephant}/bin/elephant";
            Restart = "on-failure";
        };

        Install.WantedBy = [ "graphical-session.target" ];
    };
}
