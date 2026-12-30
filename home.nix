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
    # # Building this configuration will create a copy of 'dotfiles/screenrc' in
    # # the Nix store. Activating the configuration will then make '~/.screenrc' a
    # # symlink to the Nix store copy.
    # ".screenrc".source = dotfiles/screenrc;

    # # You can also set the file content immediately.
    # ".gradle/gradle.properties".text = ''
    #   org.gradle.console=verbose
    #   org.gradle.daemon.idletimeout=3600000
    # '';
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
