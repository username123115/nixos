{
  description = "A simple NixOS flake";

  inputs = { 
  # Dotfiles is a submodule
    self.submodules = true;
    #nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
	#temporary(?) fix because some package right now is marked unsecure smh
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
	nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows  = "nixpkgs";

    };

    codex-desktop-linux.url = "github:ilysenko/codex-desktop-linux";
  };

  outputs = {self, home-manager, nixpkgs, nixpkgs-unstable, ... }@inputs:
  let
	system = "x86_64-linux";
	unstablePkgs = import nixpkgs-unstable {
	  inherit system;
	};
	unstableOverlay = final: prev: {
	  unstable = unstablePkgs;
	};

  in {
	nixosConfigurations = {
	  IUseArchBTW = let
		  username = "daniel";
		  specialArgs = { inherit username; };
	  in nixpkgs.lib.nixosSystem {
		inherit system specialArgs;
		modules = [
		  ./hosts/X1C
		  home-manager.nixosModules.home-manager 
		  {
			nixpkgs.overlays = [ unstableOverlay ];
		  }
		  {
			home-manager.useGlobalPkgs = true;
			home-manager.useUserPackages = true;

			home-manager.extraSpecialArgs = inputs // specialArgs;
			home-manager.users.${username} = import ./users/${username}/home.nix;
		  }
		  {
			nix.settings.trusted-users = [username];
		  }
		];
	  };

	  Leleif = let
		username = "daniel";
		specialArgs = { inherit username; };
	  in nixpkgs.lib.nixosSystem {
		inherit system specialArgs;
		modules = [
		  ./hosts/Leleif
		  home-manager.nixosModules.home-manager 
		  {
			nixpkgs.overlays = [ unstableOverlay ];
		  }
		  {
			home-manager.useGlobalPkgs = true;
			home-manager.useUserPackages = true;

			home-manager.extraSpecialArgs = inputs // specialArgs;
			# home-manager.users.${username} = import ./users/${username}/home.nix;
			home-manager.users.${username} = import ./users/${username}/home-min.nix; # Use minimal version
		  }
		  {
			nix.settings.trusted-users = [username];
		  }
		];
	  };

	  Sakamoto = let
		username = "daniel";
		specialArgs = { inherit username; };
	  in nixpkgs.lib.nixosSystem {
		inherit system specialArgs;
		modules = [
		  ./hosts/Sakamoto
		  home-manager.nixosModules.home-manager 
		  {
			nixpkgs.overlays = [ unstableOverlay ];
		  }
		  {
			home-manager.useGlobalPkgs = true;
			home-manager.useUserPackages = true;

			home-manager.extraSpecialArgs = inputs // specialArgs;
			home-manager.users.${username} = import ./users/${username}/home.nix; # Use minimal version
		  }
		  {
			nix.settings.trusted-users = [username];
		  }
		];
	  };

	  Linode = let
		username = "daniel";
		specialArgs = { inherit username; };
	  in nixpkgs.lib.nixosSystem {
		inherit system specialArgs;
		modules = [
		  ./hosts/Linode
		  home-manager.nixosModules.home-manager 
		  {
			nixpkgs.overlays = [ unstableOverlay ];
		  }
		  {
			home-manager.useGlobalPkgs = true;
			home-manager.useUserPackages = true;

			home-manager.extraSpecialArgs = inputs // specialArgs;
			home-manager.users.${username} = import ./users/${username}/home-bare.nix; # Use minimal version
		  }
		  {
			nix.settings.trusted-users = [username];
		  }
		];
	  };
	  Miramei = let
		  username = "daniel";
		  specialArgs = { inherit username; };
	  in nixpkgs.lib.nixosSystem {
		inherit system specialArgs;
		modules = [
		  ./hosts/Miramei
		  home-manager.nixosModules.home-manager 
		  {
			nixpkgs.overlays = [ unstableOverlay ];
		  }
		  {
			home-manager.useGlobalPkgs = true;
			home-manager.useUserPackages = true;

			home-manager.extraSpecialArgs = inputs // specialArgs;
			home-manager.users.${username} = import ./users/${username}/home.nix;
		  }
		  {
			nix.settings.trusted-users = [username];
		  }
		];
	  };

	  IUseNyarchBTW = let
		  username = "daniel";
		  specialArgs = { inherit username; };
	  in nixpkgs.lib.nixosSystem {
		inherit system specialArgs;
		modules = [
		  ./hosts/X220
		  home-manager.nixosModules.home-manager 
		  {
			nixpkgs.overlays = [ unstableOverlay ];
		  }
		  {
			home-manager.useGlobalPkgs = true;
			home-manager.useUserPackages = true;

			home-manager.extraSpecialArgs = inputs // specialArgs;
			home-manager.users.${username} = import ./users/${username}/home.nix;
		  }
		  {
			nix.settings.trusted-users = [username];
		  }
		];
	  };
	};
  };
}
