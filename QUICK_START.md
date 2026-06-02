# Private Fields Power-Up - Quick Start Guide

## What is Private Fields?

Private Fields is a Trello Power-Up that lets you create unlimited custom fields in your Trello cards. Unlike Trello's built-in Custom Fields, this Power-Up gives you:

- **Unlimited custom fields** per card
- **Field groups** to organize related fields
- **Multiple field types**: Text, Long Text, Number, Date, Checkbox, Dropdown, Multi-select
- **Templates** for quick setup (coming soon)
- **Dependent fields** - show/hide fields based on values (coming soon)
- **Excel export** (coming soon)
- **Drag & drop** reordering (coming soon)

## Installation in 5 Minutes

### Step 1: Build the Power-Up (Already Done!)
The Power-Up has been built and is ready in `dist/public/`.

### Step 2: Host It Online

Choose one of these options:

**Option A: GitHub Pages (Free & Easiest)**

1. Create a new GitHub repository: `https://github.com/new`
   - Name: `private-fields-powerup`
   - Make it Public
   - Click "Create repository"

2. Clone it:
```bash
git clone https://github.com/YOUR_USERNAME/private-fields-powerup.git
cd private-fields-powerup
```

3. Copy the built files:
```bash
cp -r /home/ubuntu/private-fields-powerup/dist/public/* .
touch .nojekyll
```

4. Push to GitHub:
```bash
git add .
git commit -m "Initial Power-Up deployment"
git push origin main
```

5. Enable GitHub Pages:
   - Go to repository Settings → Pages
   - Select "main" branch, "/ (root)" folder
   - Save

6. Your URL: `https://YOUR_USERNAME.github.io/private-fields-powerup/index.html`

**Option B: Netlify (Auto-Deploy)**

1. Go to https://netlify.com
2. Click "Add new site" → "Import an existing project"
3. Connect your GitHub repo
4. Build command: `pnpm build`
5. Publish directory: `dist/public`
6. Deploy

**Option C: Vercel**

1. Go to https://vercel.com
2. Import your GitHub repo
3. Output directory: `dist/public`
4. Deploy

### Step 3: Register in Trello

1. Go to https://trello.com/power-ups/admin
2. Click "Create a New Power-Up"
3. Accept the Joint Developer Agreement (first time only)
4. Fill the form:
   - **Name**: Private Fields
   - **Description**: Create unlimited custom fields in Trello cards
   - **Connector URL**: Your hosted URL from Step 2 (e.g., `https://YOUR_USERNAME.github.io/private-fields-powerup/index.html`)
5. Click "Create"

### Step 4: Install on Your Team

1. Go to any Trello board
2. Click "Power-Ups" (top right)
3. Search for "Private Fields" in Custom section
4. Click "Enable"

### Step 5: Start Using It!

1. Open any card
2. Click the "Private Fields" button
3. Go to "Board Settings" to create your first field group
4. Create fields and save
5. Edit card values in the "Card View" tab

## Troubleshooting

**Power-Up not showing?**
- Make sure the Connector URL is correct and accessible
- Try refreshing the page
- Check browser console (F12) for errors

**Fields not saving?**
- Click "Save Changes" in the card view
- Click "Save Configuration" in board settings
- Check browser console for errors

**Can't access the hosted URL?**
- For GitHub Pages: Wait 5-10 minutes after pushing
- Check that the URL is correct in your browser
- Verify the repository is public

## File Structure

```
private-fields-powerup/
├── client/
│   ├── public/
│   │   └── manifest.json       # Power-Up manifest
│   ├── src/
│   │   ├── contexts/
│   │   │   └── TrelloContext.tsx    # State management
│   │   ├── lib/
│   │   │   └── trello.ts           # Trello API wrapper
│   │   ├── pages/
│   │   │   ├── CardView.tsx        # Card field editor
│   │   │   └── BoardSettings.tsx   # Configuration interface
│   │   ├── App.tsx
│   │   └── main.tsx
│   └── index.html              # Main HTML (loads Trello API)
├── dist/public/                # Built files (ready to deploy)
├── INSTALLATION_GUIDE.md       # Detailed installation guide
└── SETUP.sh                    # Automated setup script
```

## Data Storage

All data is stored directly in Trello:
- **Board config** (groups, fields, templates): In board storage
- **Card values**: In card storage
- **No external database needed**: Everything stays with your Trello board

## Support

For detailed instructions, see `INSTALLATION_GUIDE.md`.

For Trello Power-Up documentation: https://developer.atlassian.com/cloud/trello/power-ups/

## What's Next?

After installation, you can:
1. Create field groups in Board Settings
2. Add custom fields to groups
3. Edit field values in cards
4. (Coming soon) Create templates for quick setup
5. (Coming soon) Set up dependent fields
6. (Coming soon) Export to Excel

---

**Questions?** Check the INSTALLATION_GUIDE.md for detailed troubleshooting.

**Ready?** Start with Step 2 above!
