{ self, ... }:

{
  flake.nixosModules.email = { config, ... }: {
    home-manager.users.monad = {
      imports = [ self.homeModules.email ];
      _module.args.fastmailSecrets = {
        imap = config.age.secrets.fastmail-imap.path;
        smtp = config.age.secrets.fastmail-smtp.path;
      };
    };
  };

  flake.homeModules.email = { config, lib, pkgs, fastmailSecrets, ... }: {
    services.mbsync = {
      enable = true;
      frequency = "*:0/2";
      postExec = ''${lib.getExe pkgs.notmuch} --config="${config.xdg.configHome}/notmuch/default/config" new'';
    };

    programs.mbsync.enable = true;
    programs.msmtp.enable = true;
    programs.notmuch = {
      enable = true;
      settings.new.tags = [ "new" "unread" ];
      hooks.postNew = ''
        notmuch tag --batch <<'TAGS'
        +inbox -- tag:new and folder:fastmail/Inbox
        +sent -- folder:fastmail/Sent and not tag:sent
        +emacs +readinglist -- tag:new and  and folder:fastmail/Inbox from:emacs-orgmode-request@gnu.org
  -inbox -- tag:inbox and folder:fastmail/Sent and not folder:fastmail/Inbox
        -new -- tag:new
        TAGS
      '';
    };

    programs.gpg = {
      enable = true;
      mutableKeys = true;
      mutableTrust = true;
    };

    services.gpg-agent = {
      enable = true;
      pinentry.package = pkgs.pinentry-curses;
    };

    accounts.email = {
      maildirBasePath = "Maildir";

      accounts.fastmail = {
        primary = true;
        address = "mxm03@fastmail.com";
        realName = "Moses Mbogba";
        flavor = "fastmail.com";
        passwordCommand = [
          "${pkgs.coreutils}/bin/cat"
          fastmailSecrets.imap
        ];

        mbsync = {
          enable = true;
          patterns = [ "INBOX" "Sent" ];
          create = "maildir";
          remove = "none";
          expunge = "none";
          extraConfig.channel.Sync = [ "PullNew" "Flags" ];
        };

        msmtp.enable = true;
        msmtp.extraConfig.passwordeval = "${pkgs.coreutils}/bin/cat ${lib.escapeShellArg fastmailSecrets.smtp}";
        notmuch.enable = true;
      };
    };
  };
}
