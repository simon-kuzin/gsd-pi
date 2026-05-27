#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"
echo "Building..."
npm run build
echo "Deploying to ~/.gsd/agent/extensions/gsd/"
cp -r dist/resources/extensions/gsd/* ~/.gsd/agent/extensions/gsd/
echo "Done."
