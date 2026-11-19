{ hostname, ... }:
{
  system.stateVersion = "26.05";
  networking.hostName = hostname;

  imports = [
    ./hardware.nix
    ./graphics.nix
    ./uinput.nix
    ./automations
  ];

  boot.kernelParams = [ "mem_sleep_default=s2idle" ];

  my.printers = [
    { name = "ET2860"; ip = "192.168.1.15"; }
  ];
}
