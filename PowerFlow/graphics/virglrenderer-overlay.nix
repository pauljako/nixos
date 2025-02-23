{
  final,
  prev,
  ...
}: {
  virglrenderer = prev.virglrenderer.overrideAttrs (old: {
    src = final.fetchurl {
      url = "https://gitlab.freedesktop.org/asahi/virglrenderer/-/archive/asahi-20241205.2/virglrenderer-asahi-20241205.2.tar.bz2";
      hash = "sha256-mESFaB//RThS5Uts8dCRExfxT5DQ+QQgTDWBoQppU7U=";
    };
    mesonFlags = old.mesonFlags ++ [(final.lib.mesonOption "drm-renderers" "asahi-experimental")];
  });
}
