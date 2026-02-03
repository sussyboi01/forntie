# 🌐 Ultraviolet Web Proxy for GitHub Pages

A fully functional web proxy powered by Ultraviolet. Access any website through your domain using: `DOMAIN/#https://LINK`

## 📁 Project Structure

```
web-proxy/
├── index.html          # Main page
├── sw.js              # Service worker
├── uv/                # Ultraviolet library files
│   ├── uv.bundle.js   # Main Ultraviolet bundle
│   ├── uv.config.js   # Configuration
│   ├── uv.handler.js  # Handler script
│   ├── uv.client.js   # Client script
│   └── uv.sw.js       # Service worker module
└── README.md          # This file
```

## 🚀 Quick Setup

### Method 1: Using GitHub (Recommended)

1. **Download Ultraviolet files first**
   
   You need to get the Ultraviolet library files. Choose one option:
   
   **Option A: Download from GitHub Release**
   - Go to: https://github.com/titaniumnetwork-dev/Ultraviolet/releases
   - Download the latest release
   - Extract `uv.bundle.js`, `uv.handler.js`, `uv.sw.js`, `uv.client.js` to the `uv/` folder
   
   **Option B: Use the download script (if you have the files locally)**
   ```bash
   chmod +x download-uv.sh
   ./download-uv.sh
   ```
   
   **Option C: Download manually from CDN**
   - Visit these URLs and save each file to the `uv/` folder:
     - https://cdn.jsdelivr.net/npm/@titaniumnetwork-dev/ultraviolet@3.2.4/dist/uv.bundle.js
     - https://cdn.jsdelivr.net/npm/@titaniumnetwork-dev/ultraviolet@3.2.4/dist/uv.handler.js
     - https://cdn.jsdelivr.net/npm/@titaniumnetwork-dev/ultraviolet@3.2.4/dist/uv.sw.js
     - https://cdn.jsdelivr.net/npm/@titaniumnetwork-dev/ultraviolet@3.2.4/dist/uv.client.js

2. **Create a new GitHub repository**
   - Go to https://github.com/new
   - Name it (e.g., `web-proxy`)
   - Make it **Public**
   - Click "Create repository"

3. **Upload all files**
   - Upload the entire `web-proxy` folder contents including:
     - `index.html`
     - `sw.js`
     - `uv/` folder with all Ultraviolet files
   
   You can either:
   - Drag and drop files in GitHub web interface
   - Use Git commands:
     ```bash
     git init
     git add .
     git commit -m "Initial commit"
     git branch -M main
     git remote add origin https://github.com/USERNAME/REPO.git
     git push -u origin main
     ```

4. **Enable GitHub Pages**
   - Go to repository Settings
   - Click "Pages" in the left sidebar
   - Under "Source", select branch: `main`
   - Select folder: `/ (root)`
   - Click "Save"
   - Wait 1-2 minutes for deployment

5. **Access your proxy!**
   - Your site: `https://USERNAME.github.io/REPO/`
   - To proxy a site: `https://USERNAME.github.io/REPO/#https://example.com`

## 📖 Usage Examples

### Direct Links
```
https://yourusername.github.io/web-proxy/#https://google.com
https://yourusername.github.io/web-proxy/#https://wikipedia.org
https://yourusername.github.io/web-proxy/#https://reddit.com
```

### Using the Interface
1. Visit your deployed site
2. Enter any URL in the input box
3. Click "Go"
4. Browse normally - the navigation bar lets you visit other sites

## ⚙️ Configuration

### Bare Server
The proxy uses a bare server for routing. The default is configured in `uv/uv.config.js`:

```javascript
bare: '/bare/'
```

For GitHub Pages, you'll need to use a public bare server. Edit `uv/uv.config.js`:

```javascript
self.__uv$config = {
    prefix: '/service/',
    bare: 'https://tomp.app/',  // Change this to your bare server
    // ... rest of config
};
```

**Public Bare Servers:**
- `https://tomp.app/`
- `https://uv.holyubofficial.net/`
- `https://incog.dev/bare/`

⚠️ **Note:** Public servers may be slow or rate-limited. For best performance, host your own.

### Host Your Own Bare Server (Optional)

For better performance:

1. Fork: https://github.com/tomphttp/bare-server-node
2. Deploy to:
   - Railway
   - Render
   - Heroku
   - Any Node.js hosting
3. Update the `bare` URL in `uv/uv.config.js`

## 🔧 Troubleshooting

### Service Worker Error
**Problem:** `Service worker registration failed`

**Solutions:**
1. Make sure all Ultraviolet files are in the `uv/` folder
2. Verify files are correctly uploaded to GitHub
3. Check browser console for specific errors
4. Clear browser cache (Ctrl+Shift+Delete)
5. Make sure you're accessing via HTTPS (GitHub Pages auto-uses HTTPS)

### 404 Errors
**Problem:** Page not found

**Solutions:**
1. Wait 2-3 minutes after enabling GitHub Pages
2. Verify GitHub Pages is enabled in Settings
3. Check that branch is set to `main` and folder to `/ (root)`
4. Make sure repository is Public

### Sites Not Loading
**Problem:** Some websites don't load through proxy

**Reasons:**
- Some sites block proxies
- CORS restrictions
- Bare server issues
- Heavy JavaScript sites may not work perfectly

**Solutions:**
- Try a different bare server
- Try a simpler website first to verify proxy works
- Check browser console for errors

### Blank Page
**Problem:** Nothing shows up

**Solutions:**
1. Open browser console (F12)
2. Look for errors
3. Verify all files uploaded correctly
4. Check that `uv/` folder has all 4 required files

## 🎯 Custom Domain (Optional)

1. Buy a domain from any registrar
2. In GitHub repo Settings → Pages
3. Add your custom domain
4. Configure DNS:
   - Add A records pointing to GitHub's IPs
   - Or add CNAME record pointing to `USERNAME.github.io`
5. Wait for DNS propagation (can take 24-48 hours)

## 🔒 Privacy & Limitations

**Privacy:**
- Traffic goes through the bare server
- For maximum privacy, host your own bare server
- Client-side processing in your browser

**Limitations:**
- Some sites won't work (streaming, heavy JS apps)
- Performance depends on bare server
- Not a replacement for a VPN
- Some sites detect and block proxies

## 📚 Resources

- [Ultraviolet GitHub](https://github.com/titaniumnetwork-dev/Ultraviolet)
- [Bare Server](https://github.com/tomphttp/bare-server-node)
- [GitHub Pages Docs](https://docs.github.com/en/pages)
- [Titanium Network Discord](https://discord.gg/unblock) - For help

## ❓ Common Questions

**Q: Can I use this for free?**
A: Yes! GitHub Pages is free for public repositories.

**Q: Will this work on mobile?**
A: Yes, it works on any device with a modern browser.

**Q: Is this legal?**
A: Using a proxy is legal, but respect website ToS and don't use for illegal activities.

**Q: Why are some sites blocked?**
A: Many sites have anti-proxy measures or your bare server might be blocked.

**Q: Can I remove the GitHub branding?**
A: GitHub Pages shows their branding on free accounts. Use a custom domain to remove it.

## 🐛 Still Having Issues?

1. Check all files are uploaded correctly
2. Verify Ultraviolet files are in `uv/` folder  
3. Make sure GitHub Pages is enabled
4. Try a different browser
5. Clear cache and cookies
6. Check browser console (F12) for errors
7. Ask for help on Titanium Network Discord

## 📝 Notes

- For educational purposes
- Respect website terms of service  
- Some sites may not work due to security restrictions
- Performance varies based on bare server

## 📄 License

Ultraviolet is licensed under the GNU GPL v3.0
