#!/bin/sh
# Builds the app for the unit (the SP-16's i.MX6: 32-bit ARM "armel", glibc 2.13) inside the toolchain container and
# checks the result.
#   scripts/build-unit.sh          → out/<name>, ready to copy to the USB stick
#   scripts/build-unit.sh clean    start from an empty build folder
# deck (the hardware, board and OS layer, with the toolchain) is ../deck next to this checkout, or DECK_DIR. The first
# run builds the toolchain image (deck's toolchains/sp16/Dockerfile: GCC 13 + a Debian wheezy sysroot), about 30 minutes.
set -eu
cd "$(dirname "$0")/.."
image=${TOOLCHAIN_IMAGE:-sp16-toolchain:v2-gcc13}
name=$(sed -n 's/^set(APP_NAME "\(.*\)")$/\1/p' CMakeLists.txt)
deck=$(cd "${DECK_DIR:-../deck}" && pwd)
docker image inspect "$image" >/dev/null 2>&1 || docker build -t "$image" "$deck/toolchains/sp16"
[ "${1:-}" = clean ] && rm -rf build/unit-armel
mkdir -p out
docker run --rm --user "$(id -u):$(id -g)" -e HOME=/tmp -v "$PWD":/work -v "$deck":/deck -w /work "$image" sh -c "
  set -e
  # A build folder configured with a toolchain file that is gone (the one before deck) cannot reconfigure: start over.
  tc=\$(sed -n 's/^CMAKE_TOOLCHAIN_FILE:FILEPATH=//p' build/unit-armel/CMakeCache.txt 2>/dev/null || true)
  if [ -n \"\$tc\" ] && [ ! -f \"\$tc\" ]; then rm -rf build/unit-armel; fi
  [ -f build/unit-armel/CMakeCache.txt ] || cmake --preset unit-armel
  cmake --build --preset unit-armel -j\$(nproc)                               # → out/$name (stripped)
  sh /deck/toolchains/sp16/check-glibc.sh out/$name                           # nothing newer than glibc 2.13
  if arm-linux-gnueabi-readelf -d out/$name | grep -E 'NEEDED.*(EGL|GLES|GAL)'; then exit 1; fi # bound at run time
  arm-linux-gnueabi-readelf -n out/$name | grep -q APPINFO                    # name, version and icon for the menu
"
ls -l "out/$name"
