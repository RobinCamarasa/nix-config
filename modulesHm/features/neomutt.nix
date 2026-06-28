{
  pkgs,
  lib,
  config,
  ...
}:
{
  options = {
    ft.neomutt.enable = lib.mkEnableOption "enables neomutt";
  };
  config = lib.mkIf config.ft.neomutt.enable {
    accounts.email.accounts = {
      robincamarasa = {
        notmuch.enable = true;
        realName = "Robin Camarasa";
        address = "robin.camarasa@pm.me";
        primary = true;
        imap = {
          host = "robin.camarasa@pm.me@127.0.0.1";
          port = 1143;
          tls.enable = false;
        };
        neomutt = {
          enable = true;
          mailboxType = "imap";
          extraConfig = ''
            set imap_authenticators=login
            set smtp_url = "smtp://robin.camarasa@pm.me@127.0.0.1:1025/"
            set spoolfile="+INBOX"
            set editor="$EDITOR"
          '';
        };
      };
    };
    programs.neomutt = {
      enable = true;
    };
    services.protonmail-bridge.enable = true;
  };
}

# Configuration for robin.camarasa@pm.me
# IMAP Settings
# Address:   127.0.0.1
# IMAP port: 1143

# Username:  robin.camarasa@pm.me
# Password:  u7w9eRkTRl2q4PBpZ9jjhg
# Security:  STARTTLS
#
# SMTP Settings
# Address:   127.0.0.1
# SMTP port: 1025
# Username:  robin.camarasa@pm.me
# Password:
# Security:  STARTTLS

#   extraConfig = ''
#     set realname = "Robin Camarasa"
#     set from = "robin.camarasa@pm.me"
#
#     set imap_authenticators=login
#     set folder = "imap://robin.camarasa@pm.me@127.0.0.1:1143"
#     set spoolfile = "+INBOX"
#     set record = "+Sent"
#
#
#     set ssl_starttls = no
#     set ssl_force_tls = no
#
#     set smtp_url = "smtp://robin.camarasa@pm.me:`pass mail/proton-bridge-thinkpad`@127.0.0.1:1025/"
#   '';
