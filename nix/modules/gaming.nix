{ pkgs, ... }:
let
  osu-lazer-tachyon-bin =
    (pkgs.osu-lazer-bin.override { nativeWayland = true; }).overrideAttrs
      (old: rec {
        version = "2026.1211.1-tachyon";
        src = pkgs.fetchurl {
          url = "https://github.com/ppy/osu/releases/download/${version}/osu.AppImage";
          hash = "sha256-AME9rmnjjZidCUU1+AKjrAXl/7uixSxlJ2ZBZFwo4+w=";
        };
        extraInstallCommands = old.extraInstallCommands + ''
          wrapProgram $out/bin/osu! --set OSU_EXTERNAL_UPDATE_STREAM tachyon
        '';
      });

  osu-lazer-tachyon-bin-low-latency = pkgs.symlinkJoin {
    name = "osu-lazer-tachyon-bin-low-latency";
    paths = [ osu-lazer-tachyon-bin ];
    nativeBuildInputs = [ pkgs.makeWrapper ];
    postBuild = ''
      wrapProgram "$out/bin/osu!" \
        --set PIPEWIRE_LATENCY 128/48000 \
        --set OSU_GRAPHICS_RENDERER veldrid \
        --set OSU_GRAPHICS_SURFACE vulkan
    '';
  };
in
{
  programs.solaar.enable = true;
  # GUI changes to dpi_extended are applied to the mouse but never saved to config.yaml
  programs.solaar.package = pkgs.solaar.overrideAttrs (old: {
    patches = (old.patches or [ ]) ++ [ ../patches/solaar/persist-dpi-extended.patch ];
  });

  hardware.wooting.enable = true;

  programs.steam.enable = true;

  environment.systemPackages = [
    osu-lazer-tachyon-bin-low-latency
  ];
}
