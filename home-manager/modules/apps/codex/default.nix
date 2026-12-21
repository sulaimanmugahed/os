{
  pkgs,
  inputs,
  ...
}:

{
  home = {
    packages = with pkgs; [
      codex # CLI; the desktop app is a separate package.
      inputs.codex-desktop.packages.${pkgs.stdenv.hostPlatform.system}.codex-desktop
    ];
  };
}
