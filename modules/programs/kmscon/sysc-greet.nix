{
  flake.modules.nixos.kmscon = {
    services.kmscon = {
      enable = true;
    };
  };
}
