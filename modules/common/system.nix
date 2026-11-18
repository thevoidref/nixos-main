{ ... }:
{
  zramSwap.enable = true;
  services.fwupd.enable = true;

  # Automount + trash (Thunar)
  services.udisks2.enable = true;
  services.gvfs.enable = true;

  hardware.enableRedistributableFirmware = true;
}
