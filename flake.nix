{
 description = "Personal NixOS configurations";

 inputs = {nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
	   serpantinum.url = "github:ilyamiro/serpantinum";
};

 outputs = { self, nixpkgsi, serpantinum, ... }: {
	nixosConfigurations = {
		nixosConfigurations.laptop = nixpkgs.lib.nixosSystem  {
   		system = "x86_64-linux";
	
   		modules = [./hosts/laptop/configuration.nix];
  		};
 	};
}
