{ pkgs, ... }:
{
  systemd.services.restic-chtech-copy = {
    description = "Copie restic B2 vers PC (chtech-n8n)";
    wants = [ "network-online.target" ];
    after = [ "network-online.target" ];
    serviceConfig = {
      Type = "oneshot";
      User = "void";
      EnvironmentFile = "/home/void/.config/restic-chtech/env";
      ExecStart = [
        "${pkgs.restic}/bin/restic copy --no-lock"
        "${pkgs.restic}/bin/restic check --read-data"
      ];
      Nice = 19;
      IOSchedulingClass = "idle";
    };
  };

  systemd.timers.restic-chtech-copy = {
    wantedBy = [ "timers.target" ];
    timerConfig = {
      OnCalendar = "Mon 12:00:00";
      Persistent = true;
      RandomizedDelaySec = "1h";
    };
  };
}