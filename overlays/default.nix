{ inputs, ... }:
{
  # https://wiki.nixos.org/wiki/Overlays
  modifications = final: prev: {
    stable = import inputs.nixpkgs-stable {
      system = final.stdenv.hostPlatform.system;
      config.allowUnfree = true;
    };
  };
}
