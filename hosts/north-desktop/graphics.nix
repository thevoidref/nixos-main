{ pkgs, ... }:
{
  services.xserver.videoDrivers = [ "nvidia" ];
  boot.initrd.kernelModules = [ "nvidia" "nvidia_modeset" "nvidia_uvm" "nvidia_drm" ];

  hardware.nvidia = {
    open = true;
    modesetting.enable = true;
    powerManagement.enable = false;
    powerManagement.finegrained = false;
    nvidiaSettings = true;
  };

  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  # NVENC for OBS (only on this host: CUDA is compiled locally)
  programs.obs-studio.package = pkgs.obs-studio.override { cudaSupport = true; };

  environment.systemPackages = [ pkgs.nvtopPackages.nvidia ];
}
