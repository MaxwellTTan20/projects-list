#!/bin/sh
# Local preview: rebuilds _site on every change and serves it with a video-friendly server.
# (`jekyll serve` can't stream video reliably.)  Usage: ./serve.sh   (stop with Ctrl-C)
cd "$(dirname "$0")"
bundle exec jekyll build --watch &
BUILD_PID=$!
trap 'kill $BUILD_PID 2>/dev/null' EXIT INT TERM
sleep 3
node dev-server.mjs _site "${PORT:-4000}"
