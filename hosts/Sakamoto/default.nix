{ config, lib, pkgs, inputs, ... }:

{
  imports = [
      ../../modules/audio.nix
	  ../../modules/av_amd.nix
      ../../modules/bluetooth.nix
      ../../modules/desktop.nix
      ../../modules/fonts.nix
      ../../modules/laptop.nix
      ../../modules/system.nix

	  ../../modules/fwupd.nix


      ../../modules/extraHosts.nix	
	  ../../modules/extra/openocd.nix
	  ../../modules/extra/udiskie.nix

	  ../../modules/extra/controllers.nix

	  ../../modules/extra/kdeconnect.nix
	  ../../modules/extra/podman.nix
	  ../../modules/extra/virtualisation.nix
      ../../modules/extra/mullvad.nix
	  ../../modules/extra/v2raya.nix
      ../../modules/extra/nix_ld.nix
      ../../modules/extra/printing.nix
      ../../modules/extra/ssh.nix
      ../../modules/extra/steam.nix
      ../../modules/extra/syncthing.nix
	  ../../modules/extra/tailscale.nix
	  ../../modules/extra/flatpak.nix
	  ../../modules/extra/xkb.nix

	  ../../modules/extra/waydroid.nix
      ./hardware-configuration-new.nix
    ];
  services.udev.packages = [ pkgs.picotool ];

  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.initrd.luks.devices.cryptroot.device = "/dev/disk/by-uuid/9eef8b04-0abb-4680-9d00-b40a6dba53b4";
  boot.kernelParams = [
  	"iommu=pt"
	"no_console_suspend"
  ];

  networking.hostName = "Sakamoto"; # Define your hostname.
  networking.networkmanager.enable = true;  # Easiest to use and most distros use this by default.

  time.timeZone = "America/Fort_Wayne";
  system.stateVersion = "26.05";

}

