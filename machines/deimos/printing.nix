{ pkgs, config, lib, ... }:
let
  inherit (lib) getExe join mapAttrs;
  avahi-domain = config.services.avahi.settings.server.domain-name;
in
{
  hardware.sane = {
    enable = true;
    extraBackends = [ pkgs.sane-airscan ];
    disabledDefaultBackends = [ "escl" ];
    openFirewall = true;
  };

  services = {
    udev.packages = [ pkgs.sane-airscan ];

    avahi = {
      enable = true;
      openFirewall = true;
    };

    printing = {
      enable = true;

      drivers = with pkgs; [
        cups-browsed
        cups-filters
      ];
    };
  };

  aquaris.dnscrypt.rules.forwarding = {
    ${avahi-domain} = "0.0.0.0:5354";
  };

  aquaris.persist.dirs = {
    "/var/lib/cups" = { };
    "/var/cache/cups" = { };
  };

  systemd.services.avahi-proxy = {
    serviceConfig.ExecStart = join " " [
      "${getExe pkgs.avahi-proxy} run"
      "--baseDomain ${avahi-domain}"
    ];

    wantedBy = [ "multi-user.target" ];
  };

  users.users = mapAttrs
    (_: _: { extraGroups = [ "lp" "scanner" ]; })
    config.aquaris.users;
}
