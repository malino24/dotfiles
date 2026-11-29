{ config, pkgs, ... }:

{
    home.packages = with pkgs; [
        (pkgs.mypaint.overrideAttrs (old: {
            postPatch = (old.postPatch or "") + ''
                      substituteInPlace lib/glib.py \
                                        --replace-fail "k.value_name" "k.name"
            '';
        }))
    ];
}
