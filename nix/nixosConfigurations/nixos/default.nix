{ nixpkgs, home-manager, ... } @ inputs:
let
    system = "x86_64-linux";
in
nixpkgs.lib.nixosSystem
{
    inherit system;
    specialArgs = { inherit inputs; };

    modules = [
        ./host

        inputs.nix-index-database.nixosModules.nix-index

        home-manager.nixosModules.home-manager
        {
            home-manager.useGlobalPkgs = false;
            home-manager.useUserPackages = true;
            home-manager.extraSpecialArgs = { inherit inputs; inherit system; };

            home-manager.users.user1 = ./user1;
        }
    ];
}
