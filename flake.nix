{
  description = "Configuración Flake de Axel";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    # MangoWM / mangowc
    mangowm = {
      url = "github:mangowm/mango";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Noctalia (Repositorio Oficial unificado para evitar compilaciones eternas)
    noctalia = {
      url = "github:noctalia-dev/noctalia";
    };

    # SilentSDDM
    silentSDDM = {
      url = "github:uiriansan/SilentSDDM";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Niri oficial
    niri-flake = {
      url = "github:sodiboo/niri-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # NiriMod GUI Configurator
    nirimod = {
      url = "github:srinivasr/nirimod";
    };

    # my-lazy-nixos-pkgs
    mlnp = {
      url = "github:mikuri12/my-lazy-nixos-pkgs";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Tu nuevo repositorio personal de paquetes dinámicos
    my-packages = {
      url = "github:Aggsx/My-NixOS-packages-";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, mangowm, noctalia, silentSDDM, niri-flake, nirimod, mlnp, my-packages, ... }@inputs: {
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";

      specialArgs = { inherit inputs; };

      modules = [
        ./configuration.nix

        # Módulos de tus inputs
        mangowm.nixosModules.mango
        silentSDDM.nixosModules.default
        niri-flake.nixosModules.niri
      ];
    };
  };
}
