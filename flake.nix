{
 description = "Personal NixOS configurations";

	inputs = {nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
		serpantinum.url = "github:ilyamiro/serpantinum";
	};

	outputs = { self, nixpkgs, serpantinum, ... }: {
		nixosConfigurations = {
			laptop = nixpkgs.lib.nixosSystem  {
   			system = "x86_64-linux";
	
   			modules = [./hosts/laptop/configuration.nix];
  			};

			desktop = nixpkgs.lib.nixosSystem {
				system = "x86_64-linux";
				specialArgs = { inherit serpantinum; };
				modules = [./hosts/desktop/configuration.nix serpantinum.nixosModules.default];
			};

			server = nixpkgs.lib.nixosSystem {
				system = "x86_64-linux";
				modules = [./hosts/server/configuration.nix];
			};
 		};
	};
}
