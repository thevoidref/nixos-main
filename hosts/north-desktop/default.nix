{ hostname, pkgs, lib, ... }:

{
  system.stateVersion = "26.05";
  
  networking.hostName = hostname;

  imports = [
    ./hardware.nix
    
    ./audio.nix
    ./boot.nix
    ./graphics.nix
    ./keyboards.nix
    ./locale.nix
    ./networking.nix
    ./nix.nix
    ./power.nix
    ./printing.nix
    ./shells.nix
    ./uinput.nix

    ../printers
  ];
}
