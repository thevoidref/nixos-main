{ pkgs, ... }:
let
  cursorTheme = "Capitaine Cursors (Nord) - White";
  cursorSize  = 36;
in
{
  environment.systemPackages = [
    pkgs.capitaine-cursors-themed
    pkgs.bibata-cursors
  ];

  environment.sessionVariables = {
    XCURSOR_THEME = cursorTheme;
    XCURSOR_SIZE  = toString cursorSize;
  };
}
