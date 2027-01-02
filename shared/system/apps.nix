{ config, pkgs, inputs, ... }:

{
  # services = {
  #   flatpak.enable = true;
  # };

  environment.systemPackages = with pkgs; [
    btop
    euro-office-desktopeditors
    luciole
    mpv
    neovim
    noctalia-greeter
    sbctl
    wget
  ];
}
