{ config, pkgs, inputs, ... }:

{
  imports = [
    inputs.noctalia.homeModules.default
  ];

  home.username = "admin";
  home.homeDirectory = "/home/admin";

  home.stateVersion = "26.11"; # Avoid changing.

  home.packages = [
  ];

  home.file = {

  };

  home.sessionVariables = {
    EDITOR = "nvim";
  };

  programs = {
    noctalia = {
      enable = true;
      settings = {
        mode = "dark";
        dock = {
          enable = true;
        };
      };
    };
    tmux = {
      enable = true;
      mouse = true;
    };
  };
  wayland.windowManager.labwc = {
    enable = true;
    autostart = [
      "noctalia"
    ];
  };

  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;
}
