{
  description = "flake template for various devShells";

  inputs = {
    flake-parts.url = "github:hercules-ci/flake-parts";
  };

  outputs = inputs @ {
    self,
    nixpkgs,
    flake-parts,
    ...
  }:
    flake-parts.lib.mkFlake {inherit inputs;} {
      systems = builtins.attrNames nixpkgs.legacyPackages;
      perSystem = {
        pkgs,
        system,
        ...
      }: {
        devShells.default = pkgs.mkShell {
          name = "nix devShell";
          buildInputs = with pkgs;
          with pkgs; [
            nil
            alejandra
          ];
        };
      };
      flake = {
        templates = rec {
          default = python-uv;
          nix = {
            path = ./template/nix;
            description = ''
              A basic Nix devShell.
            '';
          };
          python-pip = {
            path = ./template/python-pip;
            description = ''
              Python with pip
            '';
          };
#	  python-poetry = {
#            path = ./template/python-poetry;
#            description = ''
#              Python with poetry     
#            '';
#          };
          python-uv = {
            path = ./template/python-uv;
            description = ''
              Python with uv  
            '';
          };
          c = {
            path = ./template/c;
            description = ''
              C and C++
            '';
          };
        };
      };
    };
}
