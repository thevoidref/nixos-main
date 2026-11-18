{ pkgs, ... }:
{
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
    extraPackages = [ pkgs.rocmPackages.clr.icd ];
  };

  services.xserver.videoDrivers = [ "amdgpu" ];
  hardware.amdgpu.initrd.enable = true;

  services.ollama = {
    enable = true;
    package = pkgs.ollama-rocm;
    rocmOverrideGfx = "11.0.0";

    host = "127.0.0.1";
    port = 11434;

    environmentVariables = {
      OLLAMA_KEEP_ALIVE = "10m";
      OLLAMA_NUM_PARALLEL = "2";
      OLLAMA_CONTEXT_LENGTH = "8192";
      OLLAMA_FLASH_ATTENTION = "1";
      OLLAMA_KV_CACHE_TYPE = "q8_0";
      OLLAMA_IGPU_ENABLE = "1";
      ROCBLAS_TENSILE_LIBPATH = "${pkgs.rocmPackages.rocblas}/lib/rocblas/library";
    };
  };

  environment.systemPackages = with pkgs; [
    rocmPackages.rocm-smi
    nvtopPackages.amd
  ];
}
