{
  description = "NixOS that powered by 'please work'";

  inputs = {
    nixpkgs.url = "nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, home-manager, ... }:
    let
      mkHost = { hostModules }: nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = hostModules ++ [
          ./configuration.nix
          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.users.paskalsq = import ./home.nix;
            home-manager.backupFileExtension = "backup";
          }
        ];
      };
    in
    {
      nixosConfigurations = {
        desktop = mkHost {
          hostModules = [
            ./hosts/desktop/hardware-configuration.nix
            ./hosts/desktop/nvidia.nix
            #./hosts/desktop/intel.nix
          ];
        };
      };
    };
}
