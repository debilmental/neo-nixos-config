{
  description = "Configuração modular do NixOS";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-yazi-plugins = {
      url = "github:lordkekz/nix-yazi-plugins";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    radmin-vpn-linux = {
      url = "github:baptisterajaut/radmin-vpn-linux";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Cliente TUI do YouTube Music (empacotado pelo próprio projeto em flake).
    # ytm-rs é usado como binário pré-compilado; veja pkgs/ytm-rs-bin.nix.
    ytm-player = {
      url = "github:peternaame-boop/ytm-player";
      inputs.nixpkgs.follows = "nixpkgs";
    };

  };

  outputs =
    {
      self,
      nixpkgs,
      home-manager,
      ...
    }@inputs:
    {
      nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = { inherit inputs; };
        modules = [
          ./hosts/desktop/configuration.nix
          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.users.neo = import ./home/home.nix;
            # Deixa os flakes de inputs (ytm-rs, ytm-player, ...) disponíveis nos módulos home.
            home-manager.extraSpecialArgs = { inherit inputs; };
          }
        ];
      };

      formatter.x86_64-linux = nixpkgs.legacyPackages.x86_64-linux.nixfmt-tree;
    };
}
