{ pkgs, ... }:
let
  hcPing = pkgs.writeShellScript "hc-ping-chtech" ''
    url=$(cat /home/void/.config/restic-chtech/hc-url)
    case "''${1:-}" in
      start) url="$url/start" ;;
      *) [ "''${SERVICE_RESULT:-success}" = success ] || url="$url/fail" ;;
    esac
    exec ${pkgs.curl}/bin/curl -fsS -m 10 --retry 3 -o /dev/null "$url"
  '';
in
{
  systemd.services.restic-chtech-copy = {
    description = "Copie restic B2 vers PC (chtech-n8n)";
    wants = [ "network-online.target" ];
    after = [ "network-online.target" ];
    serviceConfig = {
      Type = "oneshot";
      User = "void";
      EnvironmentFile = "/home/void/.config/restic-chtech/env";
      ExecStartPre = "-${hcPing} start";
      ExecStart = [
        "${pkgs.restic}/bin/restic copy --no-lock"
        "${pkgs.restic}/bin/restic check --read-data"
        "${pkgs.restic}/bin/restic forget --prune --keep-within 7m"
      ];
      ExecStopPost = "-${hcPing}";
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