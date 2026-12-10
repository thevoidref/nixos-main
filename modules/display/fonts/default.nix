{ pkgs, ... }:
{
  fonts = {
    enableDefaultPackages = false;
    packages = with pkgs; [
      dejavu_fonts
      liberation_ttf
      noto-fonts
      noto-fonts-color-emoji
      noto-fonts-cjk-sans

      # Mono: terminal & code
      googlesans-code
      nerd-fonts.hack

      # UI
      mona-sans
      inter

      # Serif
      source-serif
    ];

    fontconfig = {
      enable = true;
      defaultFonts = {
        serif     = [ "Source Serif 4" "Liberation Serif" "DejaVu Serif" "Noto Serif" ];
        sansSerif = [ "Mona Sans" "Inter" "DejaVu Sans" "Liberation Sans" "Noto Sans" ];
        monospace = [ "Google Sans Code" "Hack Nerd Font Mono" "DejaVu Sans Mono" "Liberation Mono" "Noto Sans Mono" ];
        emoji     = [ "Noto Color Emoji" ];
      };
    };
  };
}
