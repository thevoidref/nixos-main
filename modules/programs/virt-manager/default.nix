{ ... }:
{
  programs.virt-manager.enable = true;

  virtualisation.libvirtd = {
    enable = true;
    qemu.swtpm.enable = true;   # TPM émulé pour Win11
  };
  
  virtualisation.spiceUSBRedirection.enable = true;  # passer une clé USB à la VM
}