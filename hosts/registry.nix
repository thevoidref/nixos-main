{ ... }:
{
  "dell-laptop" = {
    system        = "x86_64-linux";
    accessLists   = [ "admins" "developers" ];
    envs          = [ "niri" "gnome"];
    specialArgs   = {};
  };

  "north-desktop" = {
    system        = "x86_64-linux";
    accessLists   = [ "admins" "developers" ];
    envs          = [ "niri" "gnome"];
    specialArgs   = {};
  };
}
