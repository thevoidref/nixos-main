{ pkgs, ... }:
{
  # The niri module configures its own portals (gnome + gtk) for screencast
  programs.niri.enable = true;

  environment.sessionVariables = {
    NIXOS_OZONE_WL = "1";
  };

  environment.systemPackages = with pkgs; [
    noctalia
    adw-gtk3
    nwg-look
    kdePackages.qt6ct
    pywalfox-native

    wayland-utils
    wl-clipboard
    evince
    foot
    loupe

    xwayland-satellite
  ];
}
