{ pkgs, ... }:
{
  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;   # default compositor: weston
    theme = "sddm-astronaut-theme";
  
    settings.Theme = {
      CursorTheme = "Bibata-Modern-Ice";
      CursorSize = 32;
    };

    extraPackages = with pkgs.kdePackages; [
      qtsvg
      qtvirtualkeyboard
      qtmultimedia
    ];
  };

  environment.systemPackages = [
    (pkgs.stdenvNoCC.mkDerivation {
      pname = "sddm-astronaut-theme-custom";
      version = "1.0";
      src = ../themes/sddm-astronaut-theme;
      installPhase = ''
        mkdir -p $out/share/sddm/themes
        cp -r . $out/share/sddm/themes/sddm-astronaut-theme
      '';
    })
  ];
}
