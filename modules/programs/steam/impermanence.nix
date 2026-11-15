{
  flake.modules.homeManager.steam = {
    home.persistence.main = {
      directories = [
        ".local/share/Steam"
        ".factorio"
        ".local/share/YAFC"
        ".config/unity3d/IronGate/Valheim"
        ".config/unity3d/Ludeon Studios/RimWorld by Ludeon Studios"
        ".local/share/Paradox Interactive"
        ".local/share/Terraria"
        ".paradoxlauncher"
        ".config/Epic/EX"
      ];
      files = [
        ".steam/steam.token"
        ".steam/registry.vdf"
      ];
    };
  };
}
