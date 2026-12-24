{ config, lib, pkgs, inputs, ... }:

{
  imports = [
	../../modules/av_amd.nix
    ../../modules/bluetooth.nix
    ../../modules/desktop.nix
    ../../modules/fonts.nix
    ../../modules/system.nix
    ../../modules/extraHosts.nix	

    ../../modules/extra/podman.nix
    ../../modules/extra/virtualisation.nix
    ../../modules/extra/mullvad.nix
    ../../modules/extra/nix_ld.nix
    ../../modules/extra/ssh.nix
    ../../modules/extra/steam.nix
    ../../modules/extra/syncthing.nix
    ../../modules/extra/tailscale.nix
    ../../modules/extra/flatpak.nix
    ../../modules/extra/xkb.nix
    ./hardware-configuration.nix
  ];
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "Miramei"; # Define your hostname.
  networking.networkmanager.enable = true;  # Easiest to use and most distros use this by default.
  networking.networkmanager.wifi.powersave = false; # fixes weird issues with jitter while trying to access server

  time.timeZone = "America/Fort_Wayne";
  system.stateVersion = "25.11";

  boot.initrd.luks.devices."cryptroot" = {
	keyFile = "/dev/disk/by-partuuid/8ba7f823-3a6a-4388-8586-1c25f02b8457";
	keyFileSize = 64;
	keyFileTimeout = 60;
  };

}

