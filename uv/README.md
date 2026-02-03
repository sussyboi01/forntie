# Ultraviolet Files Directory

This folder needs the following files from Ultraviolet:

1. `uv.bundle.js` - Main Ultraviolet bundle
2. `uv.handler.js` - Request handler
3. `uv.sw.js` - Service worker module  
4. `uv.client.js` - Client-side script
5. `uv.config.js` - Configuration (already included)

## How to Get These Files

### Option 1: Download from CDN (Easiest)

Visit each URL and save the file (Right-click → Save As):

1. **uv.bundle.js**: https://cdn.jsdelivr.net/npm/@titaniumnetwork-dev/ultraviolet@3.2.4/dist/uv.bundle.js
2. **uv.handler.js**: https://cdn.jsdelivr.net/npm/@titaniumnetwork-dev/ultraviolet@3.2.4/dist/uv.handler.js
3. **uv.sw.js**: https://cdn.jsdelivr.net/npm/@titaniumnetwork-dev/ultraviolet@3.2.4/dist/uv.sw.js
4. **uv.client.js**: https://cdn.jsdelivr.net/npm/@titaniumnetwork-dev/ultraviolet@3.2.4/dist/uv.client.js

Save all files to this `uv/` directory.

### Option 2: Clone from GitHub

```bash
git clone https://github.com/titaniumnetwork-dev/Ultraviolet
cd Ultraviolet
npm install
npm run build
```

Then copy files from `dist/` folder to this directory.

### Option 3: Download Release

1. Go to https://github.com/titaniumnetwork-dev/Ultraviolet/releases
2. Download the latest release
3. Extract the dist files to this directory

## Verification

After downloading, this folder should contain:
- ✅ uv.bundle.js (~500KB)
- ✅ uv.handler.js (~50KB)
- ✅ uv.sw.js (~20KB)
- ✅ uv.client.js (~30KB)
- ✅ uv.config.js (already here)

Without these files, the proxy will NOT work!
