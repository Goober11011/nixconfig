{
 description = "Personal NixOS configurations";

 inputs = {nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";};

 outputs = { self, nixpkgs }: {
  nixosConfigurations.laptop = nixpkgs.lib.nixosSystem  {
   system = "x86_64-linux";

   modules = [./hosts/laptop/configuration.nix];
  };
 };
}
