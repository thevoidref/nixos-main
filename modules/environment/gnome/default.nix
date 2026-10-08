{ pkgs, ... }:

{
  services.xserver.enable = true;

  services.desktopManager.gnome.enable = true;

  programs.dconf.enable = true;

  environment.systemPackages = with pkgs; [
    gnome-tweaks
  ];
}