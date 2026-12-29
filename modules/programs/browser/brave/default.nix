{ ... }:
{
  home-manager.sharedModules = [
    (_: {
      programs.brave.enable = true;
    })
  ];
}
