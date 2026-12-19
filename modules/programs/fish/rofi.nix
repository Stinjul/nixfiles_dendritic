{
  flake.modules.homeManager.fish = {
    programs.rofi = {
      settings = {
        run-command = "fish -c '{cmd}'";
        run-list-command = "fish -c functions";
      };
    };
  };
}
