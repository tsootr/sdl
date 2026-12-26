#!/bin/sh
# All tests, with the driver of SDL that shows nothing.
cd "$(dirname "$0")/.." || exit 1
SDL_VIDEO_DRIVER=dummy exec "${TSOOTR:-../bootstrap/target/debug/tsootr}" test --integration "$@"
