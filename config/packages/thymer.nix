with import <nixpkgs> { };

let
  pname = "thymer";
  version = "1.0.20";

  src = pkgs.fetchurl {
    url = "https://updates.thymer.com/desktop/Thymer-${version}.AppImage";
    sha256 = "012s9m686xicacmd7v884474nc3zcq9j0hbfxi8x419wgkbfmz9d";
  };

  appimageContents = pkgs.appimageTools.extract { inherit pname version src; };
in
pkgs.appimageTools.wrapType2 rec {
  inherit pname version src;

  extraInstallCommands = ''
    install -m 444 -D ${appimageContents}/${pname}.desktop -t $out/share/applications
    substituteInPlace $out/share/applications/${pname}.desktop \
        --replace 'Exec=AppRun' 'Exec=${pname}'
    cp -r ${appimageContents}/usr/share/icons $out/share
  '';
}
