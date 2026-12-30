{ config, pkgs, inputs, ... }:

{
  boot = {
    # NOTE: UEFI Secure Boot must be in setup mode for keys to be automatically enrolled
    lanzaboote = {
      enable = true;
      autoGenerateKeys.enable = true;
      autoEnrollKeys = {
        enable = true;
        autoReboot = true;
      };
      configurationLimit = 4;
      pkiBundle = "/var/lib/sbctl";
      # NOTE: systemd-cryptenroll must be used manually to enroll keys
      measuredBoot = {
        enable = true;
        pcrs = [
          0
          4
          7
        ];
      };
    };
    loader = {
      systemd-boot.enable = false;
      efi.canTouchEfiVariables = true;
    };
    kernelPackages = pkgs.linuxPackages_latest;
  };
}
