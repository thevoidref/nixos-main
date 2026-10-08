{ pkgs, ... }:
{
    programs.obs-studio = {
    enable = true;
    enableVirtualCamera = true;
    plugins = with pkgs.obs-studio-plugins; [
        obs-pipewire-audio-capture
        obs-vaapi            # hardware encoding on AMD/Intel
        obs-move-transition
        obs-backgroundremoval
        obs-source-record
    ];
    };
}
