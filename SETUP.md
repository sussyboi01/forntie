# 🚀 QUICK START GUIDE

## Step 1: Download Ultraviolet Files ⚠️ REQUIRED

The proxy won't work without these files!

1. Open these 4 links in your browser
2. Right-click on the page → "Save As" 
3. Save each file to the `uv/` folder:

📥 **Download these 4 files:**

1. [uv.bundle.js](https://cdn.jsdelivr.net/npm/@titaniumnetwork-dev/ultraviolet@3.2.4/dist/uv.bundle.js) → Save to `uv/uv.bundle.js`
2. [uv.handler.js](https://cdn.jsdelivr.net/npm/@titaniumnetwork-dev/ultraviolet@3.2.4/dist/uv.handler.js) → Save to `uv/uv.handler.js`
3. [uv.sw.js](https://cdn.jsdelivr.net/npm/@titaniumnetwork-dev/ultraviolet@3.2.4/dist/uv.sw.js) → Save to `uv/uv.sw.js`
4. [uv.client.js](https://cdn.jsdelivr.net/npm/@titaniumnetwork-dev/ultraviolet@3.2.4/dist/uv.client.js) → Save to `uv/uv.client.js`

## Step 2: Create GitHub Repository

1. Go to https://github.com/new
2. Repository name: `web-proxy` (or anything you want)
3. Make it **Public** ✅
4. Click "Create repository"

## Step 3: Upload Files to GitHub

### Method A: Drag & Drop (Easiest)

1. In your new repo, click "uploading an existing file"
2. Drag the entire `web-proxy` folder contents
3. Make sure to include:
   - `index.html`
   - `sw.js`
   - `uv/` folder with ALL 5 files inside
4. Commit the files

### Method B: Using Git

```bash
cd web-proxy
git init
git add .
git commit -m "Initial commit"
git branch -M main
git remote add origin https://github.com/YOUR-USERNAME/web-proxy.git
git push -u origin main
```

## Step 4: Enable GitHub Pages

1. Go to your repository
2. Click **Settings** (top right)
3. Click **Pages** (left sidebar)
4. Under "Source":
   - Branch: `main`
   - Folder: `/ (root)`
5. Click **Save**
6. Wait 2 minutes ⏱️

## Step 5: Test Your Proxy! 🎉

Your proxy will be at:
```
https://YOUR-USERNAME.github.io/web-proxy/
```

To visit a site through the proxy:
```
https://YOUR-USERNAME.github.io/web-proxy/#https://example.com
```

## ⚠️ Important Configuration

Before uploading, edit `uv/uv.config.js` and change the bare server:

```javascript
bare: 'https://tomp.app/',  // Use a public bare server
```

**Public bare servers you can use:**
- `https://tomp.app/`
- `https://uv.holyubofficial.net/`
- `https://incog.dev/bare/`

## ❌ Troubleshooting

**Service Worker Error?**
- Make sure ALL 4 Ultraviolet files are in the `uv/` folder
- Clear browser cache
- Try a different browser

**404 Error?**
- Wait 2-3 minutes after enabling Pages
- Check Settings → Pages is enabled
- Verify repository is Public

**Blank page?**
- Open browser console (F12)
- Check for errors
- Verify all files uploaded correctly

## 📁 Your Final Folder Structure

```
web-proxy/
├── index.html
├── sw.js
├── uv/
│   ├── uv.bundle.js   ← Downloaded
│   ├── uv.handler.js  ← Downloaded
│   ├── uv.sw.js       ← Downloaded
│   ├── uv.client.js   ← Downloaded
│   └── uv.config.js   ✅ Already included
├── README.md
└── SETUP.md (this file)
```

## 🎯 Next Steps

- ✅ Works? Share your proxy link!
- 🔧 Want custom domain? See main README
- 🚀 Want better performance? Host your own bare server
- 💬 Need help? Join [Titanium Network Discord](https://discord.gg/unblock)

---

**That's it! You're done!** 🎊

Your URL format: `YOUR-GITHUB-PAGES-URL/#https://ANY-WEBSITE.com`
