{ config, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    foot
  ];

  programs = {
    tmux = {
      enable = true;
    };
    yazi = {
      enable = true;
    };
  };
}
