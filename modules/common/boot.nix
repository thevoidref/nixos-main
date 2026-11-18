{ pkgs, ... }:
{
  boot.loader.systemd-boot = {
    enable = true;
    configurationLimit = 10;
    consoleMode = "max";
  };
  boot.loader.efi.canTouchEfiVariables = true;

  boot.kernelParams = [ "boot.shell_on_fail" ];
  boot.initrd.systemd.enable = true;

  imports = [ ../programs/plymouth ];   # splash + silent boot
}
