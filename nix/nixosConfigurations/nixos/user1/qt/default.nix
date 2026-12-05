{ config, pkgs, ... }:

{
    qt = {
        enable = true;
        platformTheme.name = "kde";   # je nach Version auch: platformTheme = "kde";
    };
}
