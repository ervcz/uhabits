{
  description = "Development shell for Loop Habit Tracker";
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };
  outputs =
    {
      nixpkgs,
      flake-utils,
      ...
    }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = import nixpkgs {
          inherit system;
        };
      in
      {
        # The Gradle wrapper brings its own Gradle; the build wants JDK 17.
        devShells.default = pkgs.mkShell {
          packages = [ pkgs.jdk17 ];
        };
      }
    );
}
