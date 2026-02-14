{
  description = "python+uv";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils, ... }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs { inherit system; };
        
        python312WithPackages = pkgs.python312.withPackages (ps: [
          ps.pip
          ps.setuptools
          ps.virtualenv
          ps.pytest
        ]);

        commonLibs = [
          pkgs.pkg-config
          pkgs.openssl
          pkgs.zlib
          pkgs.sqlite
          pkgs.libffi
          pkgs.readline
          pkgs.postgresql.pg_config
        ];

mkPythonShell = python: pkgs.mkShell {
  buildInputs = [ pkgs.uv python ] ++ commonLibs;

  shellHook = ''
    if [ ! -d ".venv" ]; then
      ${python}/bin/python -m venv .venv
    fi

    source .venv/bin/activate
  '';
};

      in {
        devShells = {
          default = mkPythonShell python312WithPackages;
          py312 = mkPythonShell python312WithPackages;
        };
      });
}
