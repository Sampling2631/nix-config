# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

{ config, pkgs, inputs, ... }:

{
  imports =
    [
      ./hardware-configuration.nix	# Include results of hardware scan
      ./network.nix			# Imports network settings
      ../../shared/shared.nix		# Imports shared nix modules
    ];

  system.stateVersion = "26.11"; # Avoid changing. 
}
