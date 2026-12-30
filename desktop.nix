{ config, pkgs, inputs, ... }:

{
  services = {
    greetd = {
      enable = true;
      settings = {
        default_session = {
          command = "${pkgs.noctalia-greeter}/bin/noctalia-greeter-session --cmd labwc";
          user = "greeter";
        };
      };
    };
  };

  environment.systemPackages = with pkgs; [
    foot
    noctalia-greeter
  ];

  programs = {
    labwc = { 
      enable = true;
    };
    noctalia = {
      enable = true;
    };
    tmux = {
      enable = true;
    };
    yazi = {
      enable = true;
    };
  };
}
