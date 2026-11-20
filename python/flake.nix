{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    utils.url = "github:numtide/flake-utils";
  };

  outputs =
    {
      self,
      nixpkgs,
      utils,
    }:

    utils.lib.eachDefaultSystem (
      system:
      let

        pkgs = import nixpkgs {
          inherit system;
          config.allowUnfree = true;
        };

        shellPackages = with pkgs; {
          pythonPackages = python314.withPackages (
            ps: with ps; [
              # PYTHON PACKAGES HERE
            ]
          );

          sysLibs = [
            # LIBRARY DEPENDENCIES HERE
          ];

          otherTools = [
            # OTHER TOOLS HERE
          ];
        };

      in
      {
        devShells.default = pkgs.mkShell {
          packages = pkgs.lib.flatten (builtins.attrValues shellPackages);

          env = {
            LD_LIBRARY_PATH =
              if shellPackages.sysLibs != [ ] then pkgs.lib.makeLibraryPath shellPackages.sysLibs else null;
          };

          shellHook = ''
            echo "Python DevShell"
          '';
        };
      }
    );
}
