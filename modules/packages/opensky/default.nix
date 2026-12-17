{ lib
, stdenv
, fetchurl
, cmake
, appimageTools
}:

let
  pname = "Opensky";
  version = "0.8.0";
  src = fetchurl {
    url = "https://github.com/saadkamal/${pname}/releases/download/v${version}/Opensky-${version}-linux-x64.AppImage";
    sha256 = "sha256-wpKCLstSpnNUJKOkc2+sawjhKdq4C4dilNxO2edAPHg="; 
  };

  appimageContents = appimageTools.extract { inherit pname version src; };
in



appimageTools.wrapType2 rec {
  inherit pname version src; 

   extraInstallCommands = ''
      install -m 444 -D ${appimageContents}/opensky.desktop -t $out/share/applications
      substituteInPlace $out/share/applications/opensky.desktop \
        --replace-fail 'Exec=AppRun' 'Exec=opensky'
      cp -r ${appimageContents}/usr/share/icons $out/share
    '';
  
  meta = with lib; {
    description = "The best open-source alternative to OpenAI Skydive for macOS, Windows and Linux";
    homepage    = "https://github.com/saadkamal/opensky";
    license     = licenses.mit;
    maintainers = with maintainers; [ modocode ];
  };
}
