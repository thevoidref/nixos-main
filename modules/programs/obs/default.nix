{ pkgs, ... }:
{
  # CUDA: enabled per host (see hosts/north-desktop/graphics.nix)
  programs.obs-studio = {
    enable = true;
    enableVirtualCamera = true;
    plugins = with pkgs.obs-studio-plugins; [
      obs-pipewire-audio-capture
      obs-move-transition
      obs-backgroundremoval
      obs-source-record
      obs-tuna
      waveform
      obs-vertical-canvas
    ];
  };
}
