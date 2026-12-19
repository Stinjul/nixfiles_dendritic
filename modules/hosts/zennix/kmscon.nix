{
  lib,
  ...
}:
{
  flake.modules.nixos.zennix =
    { config, pkgs, ... }:
    {
      fonts.packages = with pkgs; [
        nerd-fonts.iosevka-term
      ];

      services.kmscon = {
        config = {
          # hwaccel causes strange artifacting with the fonts, don't use for now
          # hwaccel = true;
          # Although I only use my horizontal monitor in tty, hdmi-a-1 still needs to be available in all cases
          # multi-monitor = "largest";
          font-name = "IosevkaTerm Nerd Font Mono";
          xkb-model = "pc105";
          xkb-layout = "be";
        };
        extraOptions = builtins.concatStringsSep " " (
          lib.lists.flatten (
            map (m: [
              "--mode=pci-0000:0c:00.0[${m.name}]${toString m.width}x${toString m.height}@${toString m.refreshRate}"
              # The terminal size when rotating my vertical screen isn't super usable so don't rotate for now
              # "--screen=pci-0000:0c:00.0[${m.name}]${m.kmsRotation}"
            ]) config.monitors
          )
        );
      };
    };
}
