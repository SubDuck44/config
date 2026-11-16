{ pkgs, self, ... }:
let
  mvs = import self.inputs.obscura.inputs.multiverse {
    inherit (pkgs) config;
    inherit (pkgs.stdenv) system;
  };

  pkgs' = mvs.at (mvs.revOf "linux_zen" "7.2.15");
in
{
  boot = {
    kernelPackages = pkgs'.linuxPackages_zen;
    zfs.package = pkgs'.zfs;
  };

  aquaris.persist.dirs = {
    "/root/.cache/pandemonium" = { };
  };

  services = {
    ananicy = {
      enable = true;
      package = pkgs.ananicy-cpp;
      rulesProvider = pkgs.ananicy-rules-cachyos;
    };

    scx-loader = {
      enable = true;
      schedsPackages = with pkgs.scx; [ rustscheds ];
      config.default_sched = "scx_pandemonium";
    };
  };
}
