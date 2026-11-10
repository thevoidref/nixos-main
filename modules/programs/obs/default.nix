{ pkgs, ... }:
{
    programs.obs-studio = {
        enable = true;
        package = pkgs.obs-studio.override { cudaSupport = true; };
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