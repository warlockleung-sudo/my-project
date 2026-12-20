#!/bin/bash
set -e
mkdir -p dist
cat deploy/chunk-*.b64 | base64 -d | tar xz -C dist
ls dist/index.html
echo "files: $(find dist -type f | wc -l)"
