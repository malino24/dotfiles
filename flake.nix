{
    description = "A very basic flake";

    inputs = {
        nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
        nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";
        home-manager.url = "github:nix-community/home-manager/release-26.11";
        home-manager.inputs.nixpkgs.follows = "nixpkgs";
        nix-index.url = "github:NixOS/nix-index";
        nix-index.inputs.nixpkgs.follows = "nixpkgs";
        aniworld-cli.url = "github:dxmoc/aniworld-cli";
        aniworld-cli.inputs.nixpkgs.follows = "nixpkgs";
        driftwm.url = "github:malbiruk/driftwm";
        driftwm.inputs.nixpkgs.follows = "nixpkgs";
    };

    outputs = { self, nixpkgs, home-manager, ... } @ inputs:
    {
        nixosConfigurations = import ./nix/nixosConfigurations inputs;
        templates = import ./nix/templates { inherit (nixpkgs) lib; };
    };
}
