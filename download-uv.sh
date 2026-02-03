#!/bin/bash

# Download Ultraviolet files
echo "Downloading Ultraviolet files..."

cd uv

# Download from jsDelivr CDN
curl -L -o uv.bundle.js "https://cdn.jsdelivr.net/npm/@titaniumnetwork-dev/ultraviolet@3.2.4/dist/uv.bundle.js"
curl -L -o uv.handler.js "https://cdn.jsdelivr.net/npm/@titaniumnetwork-dev/ultraviolet@3.2.4/dist/uv.handler.js"
curl -L -o uv.sw.js "https://cdn.jsdelivr.net/npm/@titaniumnetwork-dev/ultraviolet@3.2.4/dist/uv.sw.js"
curl -L -o uv.client.js "https://cdn.jsdelivr.net/npm/@titaniumnetwork-dev/ultraviolet@3.2.4/dist/uv.client.js"

echo "Download complete!"
echo ""
echo "Files downloaded:"
ls -lh

cd ..
