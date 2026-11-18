{ ... }: {
  services.postgresql.enable = true;
  services.n8n.enable = true;   # http://localhost:5678
}
