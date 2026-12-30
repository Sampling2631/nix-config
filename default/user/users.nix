{ config, pkgs, inputs, ... }:

{
  imports = [
    inputs.home-manager.nixosModules.home-manager
  ];

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users."admin" = {
    isNormalUser = true;
    description = "John Thies";
    extraGroups = [ "networkmanager" "wheel" ];
    initialPassword = "admin"; 				# NOTE: change password
    packages = with pkgs; [];
  };

  home-manager = {
    extraSpecialArgs = { inherit inputs; };
    useUserPackages = true;
    useGlobalPkgs = true;
    users = {
      "admin" = import ./home-manager/admin/home.nix;
    };
  };
}
