{
  inputs,
  ...
}:
{
  flake.modules.nixos.zennix =
    { pkgs, ... }:
    {
      imports = with inputs.self.modules.nixos; [
        user-stinjul-desktop
        hyprland
        yubikey-touch-detector
        rosec
      ];
      home-manager.users.stinjul =
        { config, lib, ... }:
        {
          imports = with inputs.self.modules.homeManager; [
            user-stinjul-desktop-dux

            chromium
            mullvad
            android-tools
            rosec
            element

            hyprland
            rofi
            # quickshell
            # dux

            vintagestory
            starsector

            llama-cpp
            omp
          ];
          home.stateVersion = "23.11";

          sops.defaultSopsFile = ./secrets.sops.yaml;
          services.rosec = {
            enable = true;
            settings = {
              autolock = {
                on_session_lock = true;
              };
              provider = [
                {
                  id = "local";
                  kind = "local";
                  # docs seem to be kinda wrong on this, toplevel path is the only option that sets the path correctly
                  # https://jmylchreest.github.io/rosec/configuration#provideroptions--local-vault-kind--local
                  # options.path = "${config.xdg.dataHome}/rosec/providers/local.vault";
                  path = "${config.xdg.dataHome}/rosec/providers/local.vault";
                }
              ];
            };
          };

          home = {
            packages =
              let
                # pkgsRocm = import pkgs.path {
                #   localSystem = pkgs.stdenv.hostPlatform;
                #   config.rocmSupport = true;
                # };
              in
              [
                pkgs.winbox
                pkgs.krita
                pkgs.python3
                # pkgsRocm.comfyui
                # self'.packages.omp-sandbox
              ];
            persistence.main = {
              directories = [
                "Work"
              ];
            };
          };
          wayland.windowManager.hyprland.settings = {
            workspace_rule = lib.concatMap (ws: [
              {
                workspace = ws;
                monitor = "DP-3";
              }
              {
                workspace = ws;
                monitor = "DP-2";
              }
            ]) (lib.range 1 10);
            monitor = map (m: {
              output = m.name;
              mode = "${toString m.width}x${toString m.height}@${toString m.refreshRate}";
              position = "${toString m.x}x${toString m.y}";
              transform = ((builtins.div m.rotate 90) + (if m.flipped then 4 else 0));
            }) (config.monitors);
          };
        };
    };
}
