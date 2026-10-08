{ pkgs, ... }:

{
  networking.networkmanager.enable = true;
  hardware.bluetooth.enable = true;

  services.openssh.enable = false;

  networking.firewall.enable = true;
}
