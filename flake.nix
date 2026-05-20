{
  description = "Example nix-darwin system flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-25.11-darwin";
    nix-darwin.url = "github:nix-darwin/nix-darwin/nix-darwin-25.11";
    nix-darwin.inputs.nixpkgs.follows = "nixpkgs";
    
    home-manager.url = "github:nix-community/home-manager/release-25.11";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs = inputs@{ self, nix-darwin, nixpkgs, home-manager }:
  {
    darwinConfigurations."mozart" = nix-darwin.lib.darwinSystem {
      modules = [
        home-manager.darwinModules.home-manager {
	        nixpkgs.hostPlatform = "aarch64-darwin";
          nixpkgs.config.allowUnfree = true;

          users.users.mgruner = {
	          name = "mgruner";
	          home = "/Users/mgruner";
	        };

          home-manager.useGlobalPkgs = true;
	        home-manager.useUserPackages = true;

          home-manager.users.mgruner = import ./users/mgruner.nix;

          system.stateVersion = 6;
	}
      ];
    };
  };
}
