{
  description = "Nix with Flakes";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";

      # Use the same nixpkgs revision as the NixOS system.
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    { nixpkgs, home-manager, ... }:
    let
      system = "x86_64-linux";

      mkHost =
        hostName: hostModule:
        nixpkgs.lib.nixosSystem {
          inherit system;

          modules = [
            hostModule

            # Keep the flake output name and system hostname identical.
            {
              networking.hostName = hostName;
            }

            home-manager.nixosModules.home-manager
            {
              home-manager = {
                useGlobalPkgs = true;
                useUserPackages = true;

                users = {
                  memphis = ./home/memphis;
                };
              };
            }
          ];
        };
    in
    {
      nixosConfigurations = {
        t14 = mkHost "t14" ./hosts/t14;
        l530 = mkHost "l530" ./hosts/l530;
      };

      formatter.${system} = nixpkgs.legacyPackages.${system}.nixfmt-tree;
    };
}
