{ pkgs, ... }:
{
  boot.loader.systemd-boot = {
    enable = true;
    configurationLimit = 10;
    consoleMode = "max";
  };
  boot.loader.efi.canTouchEfiVariables = true;

  boot.kernelParams = [ "boot.shell_on_fail" ];

  imports = [ ../programs/plymouth ];   # splash + silent boot
}
