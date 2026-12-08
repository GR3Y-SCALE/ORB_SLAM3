{
  description = "ORB-SLAM3 packaged against the nixpkgs pinned by nix-ros-overlay";

  inputs = {
    # Same pin as Project-NOMAD's devenv, so the library is built against the
    # same OpenCV, Boost and Eigen as the ROS packages that link it.
    nix-ros-overlay.url = "github:lopsided98/nix-ros-overlay/c1b3e6b7f2146af98748735d263f5bf584275461";
    nixpkgs.follows = "nix-ros-overlay/nixpkgs";
  };

  outputs =
    {
      self,
      nixpkgs,
      nix-ros-overlay,
    }:
    let
      systems = [
        "x86_64-linux"
        "aarch64-linux"
      ];
      pkgsFor =
        system:
        import nixpkgs {
          inherit system;
          overlays = [
            nix-ros-overlay.overlays.default
            self.overlays.default
          ];
        };
    in
    {
      overlays.default = final: prev: {
        orb-slam3 = final.callPackage ./package.nix { };
      };

      packages = nixpkgs.lib.genAttrs systems (
        system:
        let
          pkgs = pkgsFor system;
        in
        {
          inherit (pkgs) orb-slam3;
          default = pkgs.orb-slam3;
        }
      );
    };
}
