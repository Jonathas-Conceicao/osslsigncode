{
  description = "osslsigncode — OpenSSL-based Authenticode signing tool";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs }: 
    let
      system = "x86_64-linux"; # or use builtins.currentSystem in a let-binding before
      pkgs = import nixpkgs { inherit system; };
    in {
      packages.${system}.default = pkgs.stdenv.mkDerivation {
        pname = "osslsigncode";
        version = "local";

        src = ./.;

        buildInputs = [
          pkgs.openssl
          pkgs.curl
          pkgs.pkg-config
          pkgs.cmake
        ];

        configurePhase = ''
          cmake -S . -B build -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX=$out
        '';
        buildPhase = ''
          cmake --build build
        '';
        installPhase = ''
          cmake --install build
        '';
      };

      devShells.${system}.default = pkgs.mkShell {
        buildInputs = [
          pkgs.openssl
          pkgs.curl
          pkgs.pkg-config
          pkgs.cmake
        ];
      };
    };
}
