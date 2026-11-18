{ hostname, ... }:
{
  # CHECK: must match the NixOS version this laptop was installed with
  system.stateVersion = "26.05";
  networking.hostName = hostname;

  imports = [
    ./hardware.nix
    ./graphics.nix
    ./power.nix
  ];

  my.printers = [
    { name = "ET-2750"; ip = "192.168.1.79"; }
    { name = "XP-2200"; ip = "192.168.1.10"; }
  ];
}
