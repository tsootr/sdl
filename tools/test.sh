#!/bin/sh
# All tests, with the drivers of SDL that show and play nothing.
cd "$(dirname "$0")/.." || exit 1
SDL_VIDEO_DRIVER=dummy SDL_AUDIO_DRIVER=dummy exec "${TSOOTR:-../bootstrap/target/debug/tsootr}" test --integration "$@"
