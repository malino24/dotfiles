{ nixpkgs, home-manager, system, pkgs-unstable, ... } @ inputs:

nixpkgs.lib.nixosSystem
{
    inherit system;

    specialArgs = { inherit inputs; inherit pkgs-unstable; };

    modules = [
        ./host

        home-manager.nixosModules.home-manager
        {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.extraSpecialArgs = { inherit inputs; inherit pkgs-unstable; };

            home-manager.users.user1 = ./user1;
        }
    ];
}
