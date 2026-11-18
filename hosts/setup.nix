{ lib, hostCfg, ... }:
{
  imports = [
    ../modules/common
    ../modules/display/cursors
    ../modules/display/fonts
    ../modules/display/sddm
    ../modules/display/gtk
  ]
  ++ lib.concatMap
    (env:
      let path = ../modules/environment + "/${env}";
      in lib.optionals (builtins.pathExists path) [ path ])
    (hostCfg.envs or []);
}
