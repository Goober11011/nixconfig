{
 description = "Personal NixOS configurations";

 input = {nixpkgs.url = "github:NixOS/nixpkgs/nixos-RELEASE";};

 outputs = { self, nixpkgs }: {
  nixConfigurations.laptop = nixpkgs.lib.nixosSystem  {
   system = "x86_64-linux";

   modules = [./hosts/laptop/configuration.nix];
  };
 };
}
