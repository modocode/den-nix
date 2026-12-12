{ ... }:
{
  flake.nixosModules.rclone-gdrive =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      cfg = config.services.rclone-gdrive;
    in
    {
      options.services.rclone-gdrive = {
        enable = lib.mkEnableOption "Google Drive Syncing With Rclone";
      };

      config = lib.mkIf cfg.enable {
        programs.fuse.enable = true;

        systemd.user.services.rclone-gdrive = {
          description = "Google Drive rclone FUSE mount";
          after = [ "network-online.target" ];
          wants = [ "network-online.target" ];
          wantedBy = [ "default.target" ];
          path = lib.mkBefore [ (dirOf config.security.wrapperDir) ];

          serviceConfig = {
            Type = "notify";
            ExecStartPre = "${pkgs.coreutils}/bin/mkdir -p %h/mnt/gdrive";
            ExecStart = ''
              ${pkgs.rclone}/bin/rclone mount \
                gdrive: %h/mnt/gdrive \
                --config=%h/.config/rclone/rclone.conf \
                --cache-dir=%h/.cache/rclone \
                --vfs-cache-mode=full \
                --vfs-cache-max-size=5G \
                --vfs-cache-max-age=24h \
                --dir-cache-time=10m \
                --poll-interval=1m
            '';
            ExecStop = "${config.security.wrapperDir}/fusermount3 -uz %h/mnt/gdrive";
            Restart = "on-failure";
            RestartSec = 10;
          };
        };
      };
    };
}
