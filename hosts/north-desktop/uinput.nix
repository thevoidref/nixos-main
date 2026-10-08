{ ... }:

{
  hardware.uinput.enable = true;

  users.groups.uinput = {};

  services.udev.extraRules = ''
    KERNEL=="uinput", GROUP="uinput", MODE="0660"
  '';
}