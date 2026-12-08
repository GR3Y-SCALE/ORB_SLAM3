# ORB-SLAM3 as shared libraries, headers, the ORB vocabulary and a CMake
# package (ORB_SLAM3::ORB_SLAM3). Built without Pangolin (no viewer) and
# without the example programs.
{
  lib,
  stdenv,
  cmake,
  eigen,
  boost,
  opencv,
  openssl,
}:

stdenv.mkDerivation {
  pname = "orb-slam3";
  version = "1.0-unstable";

  src = lib.fileset.toSource {
    root = ./.;
    fileset = lib.fileset.unions [
      ./CMakeLists.txt
      ./cmake
      ./include
      ./src
      ./Thirdparty
      ./Vocabulary
      ./Examples
    ];
  };

  nativeBuildInputs = [ cmake ];
  # Propagated: ORB-SLAM3's public headers include them and the exported
  # target links them.
  propagatedBuildInputs = [
    eigen
    boost
    opencv
    openssl
  ];

  cmakeFlags = [
    "-DCMAKE_BUILD_TYPE=Release"
    "-DORB_SLAM3_WITH_PANGOLIN=OFF"
    "-DORB_SLAM3_BUILD_EXAMPLES=OFF"
  ];

  meta = {
    description = "ORB-SLAM3 visual, visual-inertial and multi-map SLAM library";
    homepage = "https://github.com/UZ-SLAMLab/ORB_SLAM3";
    license = lib.licenses.gpl3Only;
    platforms = [
      "x86_64-linux"
      "aarch64-linux"
    ];
  };
}
