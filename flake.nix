{
    description = "A very basic flake";

    inputs = {
        nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
        nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";
        home-manager.url = "github:nix-community/home-manager/release-26.05";
        home-manager.inputs.nixpkgs.follows = "nixpkgs";
    };

    outputs = { self, nixpkgs, nixpkgs-unstable, home-manager, ... } @ inputs:
    let
        system = "x86_64-linux";

        pkgs-unstable = import nixpkgs-unstable {
            inherit system;
            config.allowUnfree = true; # falls nötig
        };
    in
    {
        nixosConfigurations = import ./nix/nixosConfigurations (inputs // { inherit system; inherit pkgs-unstable; });
        templates = import ./nix/templates { inherit (nixpkgs) lib; };
    };
}
