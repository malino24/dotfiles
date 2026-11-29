{ config, pkgs, ... }:

{
    programs.vim.enable = true;
    programs.vim.defaultEditor = true;
    programs.vim.packageConfigurable = pkgs.vim-full;
}
