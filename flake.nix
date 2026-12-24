{
  description = "A simple NixOS flake";

  inputs = { 
  # Dotfiles is a submodule
    self.submodules = true;
    #nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
	#temporary(?) fix because some package right now is marked unsecure smh
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
	nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";

    codex-desktop-linux.url = "github:ilysenko/codex-desktop-linux";
  };

  outputs = {self, nixpkgs, nixpkgs-unstable, ... }@inputs:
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
		  {
			nixpkgs.overlays = [ unstableOverlay ];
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
		  {
			nixpkgs.overlays = [ unstableOverlay ];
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
		  {
			nixpkgs.overlays = [ unstableOverlay ];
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
		  {
			nixpkgs.overlays = [ unstableOverlay ];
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
		  {
			nixpkgs.overlays = [ unstableOverlay ];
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
		  {
			nixpkgs.overlays = [ unstableOverlay ];
		  }
		  {
			nix.settings.trusted-users = [username];
		  }
		];
	  };
	};
  };
}
