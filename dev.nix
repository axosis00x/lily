# blood's `ui` package only accepts system headers that really live in /usr/include, and nix
# normally puts symlinks there. this gives the build a /usr with real copies of the headers.
{ pkgs ? import <nixpkgs> { } }:
let
  libs = with pkgs; [
    wayland libxkbcommon libxcb xorgproto harfbuzz fontconfig freetype wgpu-native
  ];
  headers = pkgs.runCommand "lily-headers" { } ''
    mkdir -p $out
    for d in ${pkgs.lib.concatMapStringsSep " " (p: "${pkgs.lib.getDev p}/include") (libs ++ [ pkgs.glibc ])}; do
      cp -rL --no-preserve=mode $d/. $out/
    done
  '';
in
pkgs.buildFHSEnv {
  name = "lily-dev";
  targetPkgs = p: [ p.clang p.vulkan-loader ] ++ libs;
  extraBwrapArgs = [ "--ro-bind ${headers} /usr/include" ];
}
