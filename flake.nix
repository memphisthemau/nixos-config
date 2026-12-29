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

  outputs = {
    self,
    nixpkgs,
    home-manager,
    ...
  } @ inputs: {
      # create a nixOS-system module i call 'nixos' (hostname)
      nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {

      # define system architecture, so packages know how to install
      system = "x86_64-linux";
      
      # let the modules include my inputs using the builtin 'specialArgs' attribute
      specialArgs = { inherit inputs; };
      modules = [
        # Point to a Nix file containing my system configuration
        ./configuration.nix
	home-manager.nixosModules.home-manager
	{
	  home-manager = {
	    useGlobalPkgs = true;

            extraSpecialArgs = { inherit inputs; };
	    users = {
	      memphis = ./home/memphis.nix;
	    };
	  };
	}
      ];
    };
  };
}
