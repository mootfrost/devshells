{
  description = "c/c++ devShell";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils, ... }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs { inherit system; };

        commonLibs = with pkgs; [
        ];
      in {
        devShells = {
          default = pkgs.mkShell {
            buildInputs = with pkgs; [
            gcc
            gdb
            cmake
            clang
	    gdb
	    valgrind
            clang-tools
            

            gnuplot
            diffutils
            shellcheck
            doxygen
          ] ++ commonLibs;
        };
        };
      });
}
