{ config, pkgs, inputs, ... }:

{
  imports = [
    ./system/apps.nix			# Contains miscellaneous programs
    ./system/boot.nix			# Manages boot settings like Secure Boot and TPM decryption
    ./system/config.nix			# Catch-all for other system configuration so far
    ./system/desktop.nix		# Contains essential packages for desktop environment
    ./system/floorp.nix			# Installs floorp browser, together with config in flake.nix
    ./system/locale.nix			# Sets language, charset, and time zone
    ./user/users.nix			# Contains config for user accounts and imports home.nix
    inputs.home-manager.nixosModules.home-manager
  ];
}
