{ pkgs, ... }:
let
  osu-lazer-latest-bin =
    (pkgs.osu-lazer-bin.override { nativeWayland = true; }).overrideAttrs
      (old: rec {
        version = "2026.1223.1-lazer";
        src = pkgs.fetchurl {
          name = "osu-${version}.AppImage";
          url = "https://github.com/ppy/osu/releases/download/${version}/osu.AppImage";
          hash = "sha256-uDmFdTLuzgD3TICGO4f8knu4GDEsbgyJ2XXeD4PomT0=";
        };
        extraInstallCommands = old.extraInstallCommands + ''
          wrapProgram $out/bin/osu! --set OSU_EXTERNAL_UPDATE_STREAM tachyon
        '';
      });

  osu-lazer-latest-bin-low-latency = pkgs.symlinkJoin {
    name = "osu-lazer-latest-bin-low-latency";
    paths = [ osu-lazer-latest-bin ];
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
    osu-lazer-latest-bin-low-latency
  ];
}
