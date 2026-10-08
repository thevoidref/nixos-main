{ pkgs, ... }:
let
  cursorTheme = "Capitaine Cursors (Nord) - White";
  cursorSize  = 36;
in
{
  environment.systemPackages = with pkgs; [
    bibata-cursors
    capitaine-cursors-themed
  ];

  environment.sessionVariables = {
    XCURSOR_THEME = cursorTheme;
    XCURSOR_SIZE  = toString cursorSize;
  };
}