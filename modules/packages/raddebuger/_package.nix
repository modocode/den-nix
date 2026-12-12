{ lib
, stdenv
, fetchFromGitHub
, gcc
, pkg-config
, pkgs
}:


stdenv.mkDerivation rec {
  pname = "raddebugger";
  version = "0.9.29";

   src = pkgs.fetchFromGitHub {
    owner = "EpicGames";
    repo = "raddebugger";
    rev = "5b0d5f67a46af5fffa52322e95a116dabf393103";
    hash = "sha256-fmFGAI2MCvvWAJ1GgmQ3rZOw5ocU+FzRpYSQeUH/z0o=";
  };

  nativeBuildInputs = [ gcc pkg-config ];

  buildInputs = with pkgs; [
    freetype
    libx11
    libxext
    libxfixes
    libxrandr
    libGL
    # libegl

  ];

  buildPhase = ''
  runHook preBuild
  bash ./build.sh raddbg gcc
  runHook postBuld

'';
  
  installPhase = ''
   runHook preInstall
   install -Dm755 build/raddbg "$out/bin/raddbg"
   runHook postInstall
   '';            

  
  meta = with lib; {
    description = "A native, user-mode, multi-process, graphical debugger.";
    homepage    = "https://github.com/EpicGames/raddebugger";
    license     = licenses.mkLicense {
      shortName = "Epic Games License";
      free = true;
    };
    maintainers = with maintainers; [  ];
  };
}
