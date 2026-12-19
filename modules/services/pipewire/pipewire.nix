{
  flake.modules.nixos.pipewire = { pkgs, ... }: {
    environment.systemPackages = [ pkgs.pipewire.jack ];
    security.rtkit.enable = true;
    services.pulseaudio.enable = false;
    services.pipewire = {
      enable = true;
      alsa.enable = true;
      pulse.enable = true;
      # jack.enable = true;
    };
  };
}
