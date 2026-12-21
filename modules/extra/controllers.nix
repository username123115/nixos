{ pkgs, lib, ... } : {
  hardware.xpadneo.enable = true;

  hardware.uinput.enable = true;
  services.udev.packages = [ pkgs.game-devices-udev-rules ];
}
