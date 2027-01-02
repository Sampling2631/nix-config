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

  programs = {
    foot.enable = true;
    labwc.enable = true;
    noctalia.enable = true;
    tmux.enable = true;
  };
}
