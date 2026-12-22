{
  inputs,
  self,
  ...
}:
{
  flake.modules.homeManager.user-stinjul-desktop-dux =
    {
      config,
      ...
    }:
    {
      imports = with inputs.self.modules.homeManager; [
        dux
      ];
      programs.dank-material-shell = {
        managePluginSettings = true;
        plugins = {
          dankKDEConnect = {
            enable = true;
          };
          dankHyprlandWindows = {
            enable = true;
          };
        };
        settings = {
          configVersion = 52;

          # We need a minimal dock config to prevent dms from generating the default so we can disable it
          dockConfigs = [
            {
              enabled = false;
              id = "dock";
            }
          ];

          fontFamily = "Iosevka";
          monoFontFamily = "IosevkaTerm Nerd Font Mono";
          currentThemeName = "dynamic";
          currentThemeCategory = "dynamic";
          matugenSpec = "2025";
          matugenScheme = "scheme-tonal-spot";
          # matugenSeedColor = "#d5911a";

          springBounce = 0;
          motionEffect = 0;
          notificationShowTimeoutBar = true;

          osdMediaVolumeEnabled = false;

          bluetoothMprisEnabled = false;
          windSpeedUnit = "kmh";
          useAutoLocation = true;
          clockFormat = "24h";
          firstDayOfWeek = 1;
          dashOptions = {
            media = {
              lyrics = false;
            };
          };

          cursorSettings = {
            theme = "Bibata-Modern-Classic";
            size = 24;
          };

          notificationRules = [
            {
              enabled = true;
              field = "appName";
              pattern = "chromium";
              matchType = "contains";
              action = "default";
              urgency = "normal";
              bypassDnd = false;
            }
          ];

          barConfigs = [
            {
              id = "default";
              name = "Main";
              enabled = true;
              position = 0;
              widgetStyle = "pills";
              barLengthMode = "full";
              fontScale = 1.13;
              leftWidgets = [
                "launcherButton"
                {
                  id = "workspaceSwitcher";
                  enabled = true;
                  showWorkspaceIndex = false;
                  showWorkspaceName = true;
                  workspaceIndicatorCompact = false;
                  workspaceIndicatorRoundness = -1;
                  workspaceIndicatorStyle = "pills";
                  showWorkspaceApps = false;
                  showOccupiedWorkspacesOnly = true;
                  showSpecialWorkspaces = false;
                }
                "focusedWindow"
              ];
              centerWidgets = [
                "music"
                "clock"
                "weather"
              ];
              rightWidgets = [
                {
                  id = "dankKDEConnect";
                  enabled = true;
                }
                "systemTray"
                "clipboard"
                "cpuUsage"
                "memUsage"
                "notificationButton"
                "battery"
                "controlCenterButton"
              ];
            }
          ];
        };
        session = {
          recentColors = [
            "#d5911a"
          ];

          materialWallpapers = {
            "" = {
              shared = {
                preset = "dank";
                seed = "#d5911a";
              };
              light = {
                preset = "dank";
                seed = "#d5911a";
              };
              dark = {
                preset = "dank";
                seed = "#d5911a";
              };
            };
          };

          timeLocale = "nl";
        };
      };
    };
}
