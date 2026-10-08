{ pkgs, ... }:
{
  fonts = {
    enableDefaultPackages = true;
    packages = with pkgs; [
      dejavu_fonts
      liberation_ttf
      noto-fonts
      noto-fonts-color-emoji

      # Mono : Terminal & Code (Nerd)
      nerd-fonts.fira-code
      nerd-fonts.hack
      googlesans-code
      
      # UI
      mona-sans
      inter

      # Serif
      source-serif
    ];

    fontconfig = {
      enable = true;
      defaultFonts = {
        serif     = [ "Source Serif 4" "Liberation Serif" "DejaVu Serif" "Liberation Serif" "Noto Serif"];
        sansSerif = [ "Mona Sans" "Inter" "DejaVu Sans" "Liberation Sans" "Noto Sans"];
        monospace = [ "Google Sans Code" "Hack Nerd Font Mono" "DejaVu Sans Mono" "Liberation Mono" "Noto Sans Mono"];
      };
    };
  };
}