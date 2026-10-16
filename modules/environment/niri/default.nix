{ pkgs, lib, ... }:

{
  programs.niri.enable = true;
  programs.xwayland.enable = true;

  xdg.portal = {
    enable = true;
    xdgOpenUsePortal = true;

    extraPortals = with pkgs; [
      xdg-desktop-portal-gtk
      xdg-desktop-portal-wlr
    ];

    config.niri = {
      default = lib.mkForce [ "wlr" "gtk" ];
      "org.freedesktop.impl.portal.ScreenCast" = [ "wlr" ];
      "org.freedesktop.impl.portal.Screenshot" = [ "wlr" ];
    };
  };

  environment.sessionVariables = {
    NIXOS_OZONE_WL = "1";
  };

  environment.systemPackages = with pkgs; [
    noctalia-shell
    adw-gtk3
    nwg-look
    kdePackages.qt6ct
    pywalfox-native

    wayland-utils
    udisks

    wl-clipboard
    evince

    foot
    galculator
    loupe
    clapper

    xwayland-satellite
  ];
}