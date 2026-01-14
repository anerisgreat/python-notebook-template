{
  #https://nix.dev/guides/recipes/python-environment.html
  description = "Python development environment";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    nixpkgs-python.url = "github:cachix/nixpkgs-python";
  };

  outputs = { self, nixpkgs, nixpkgs-python }:
    let
      system = "x86_64-linux";

      pkgs = import nixpkgs { inherit system; };

      pythonWithPackages =
        (pkgs.python3.withPackages (python-pkgs: with python-pkgs; [
          #Add packages here
          numpy
        ] ));
    in
    rec {
        devShells.${system}.default = pkgs.mkShell {
          nativeBuildInputs = with pkgs; [
            pythonWithPackages
            #Add extra packages here
            #firefox
          ];
        };
    };
}
