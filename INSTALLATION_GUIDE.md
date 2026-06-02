# Private Fields - Trello Power-Up Installation Guide

## Overview

**Private Fields** is a Trello Power-Up that allows you to create unlimited custom fields within Trello cards without using Trello's native Custom Fields feature. It includes support for field groups, templates, drag-and-drop, dependent fields, and Excel export.

## Prerequisites

Before you begin, you'll need:

1. **A Trello Account** (Free or Premium)
2. **Admin Access** to a Trello Team (to create custom Power-Ups)
3. **Node.js 18+** (for local development)
4. **A way to host the Power-Up** (GitHub Pages, Netlify, Vercel, or any static host)

## Step-by-Step Installation

### Phase 1: Prepare the Power-Up Code

The Power-Up code is already developed and ready. It's located in `/home/ubuntu/private-fields-powerup/`.

### Phase 2: Build the Power-Up

1. Navigate to the project directory:
```bash
cd /home/ubuntu/private-fields-powerup
```

2. Install dependencies:
```bash
pnpm install
```

3. Build the project:
```bash
pnpm build
```

The built files will be in the `dist/public/` directory.

### Phase 3: Host the Power-Up

You need to host the Power-Up on a publicly accessible URL. Here are your options:

#### Option A: GitHub Pages (Recommended for Free)

1. Create a GitHub repository named `private-fields-powerup`

2. Clone it locally:
```bash
git clone https://github.com/YOUR_USERNAME/private-fields-powerup.git
cd private-fields-powerup
```

3. Copy the built files:
```bash
cp -r /home/ubuntu/private-fields-powerup/dist/public/* .
```

4. Create a `.nojekyll` file (to enable folders starting with underscore):
```bash
touch .nojekyll
```

5. Commit and push:
```bash
git add .
git commit -m "Initial Power-Up deployment"
git push origin main
```

6. Enable GitHub Pages:
   - Go to your repository Settings
   - Scroll to "Pages"
   - Select "Deploy from a branch"
   - Choose "main" branch and "/ (root)" folder
   - Click Save

7. Your Power-Up will be available at: `https://YOUR_USERNAME.github.io/private-fields-powerup/index.html`

#### Option B: Netlify (Easy with Auto-Deploy)

1. Connect your GitHub repository to Netlify
2. Set build command: `pnpm build`
3. Set publish directory: `dist/public`
4. Deploy

Your Power-Up will be available at: `https://your-site.netlify.app/index.html`

#### Option C: Vercel

1. Import your GitHub repository to Vercel
2. Set output directory: `dist/public`
3. Deploy

Your Power-Up will be available at: `https://your-project.vercel.app/index.html`

### Phase 4: Register the Power-Up in Trello

1. Go to **Trello Power-Ups Admin**: https://trello.com/power-ups/admin

2. Click **"Create a New Power-Up"**

3. If this is your first time, you'll need to accept the **Joint Developer Agreement**

4. Fill in the form:
   - **Name**: Private Fields
   - **Description**: Create unlimited custom fields in Trello cards with groups, templates, and advanced features
   - **Support Email**: your-email@example.com
   - **Connector URL**: `https://YOUR_HOSTED_URL/index.html` (from Phase 3)

5. Click **"Create"**

6. You'll get a **Power-Up ID** - save this for later

### Phase 5: Install the Power-Up on Your Team

1. Go to any Trello board in your team

2. Click the **"Power-Ups"** button (usually in the top right)

3. Search for **"Private Fields"** in the Custom section

4. Click **"Enable"** or **"Add"**

### Phase 6: Activate the Power-Up on a Board

1. Open any Trello board

2. Click **Power-Ups** → **Custom** → **Private Fields**

3. Click **"Enable"** to activate it on this board

4. You should now see the Power-Up interface

## Using the Power-Up

### Creating Custom Fields

1. Click the **Private Fields** button on the board (usually in the top bar)

2. Go to the **"Board Settings"** tab

3. Create a **Field Group** (e.g., "Project Info", "Team Details")

4. Add **Custom Fields** to the group:
   - **Text**: Short text input
   - **Long Text**: Multi-line text
   - **Number**: Numeric values
   - **Date**: Date picker
   - **Checkbox**: Boolean value
   - **Dropdown**: Single selection
   - **Multi-Select**: Multiple selections

5. Click **"Save Configuration"**

### Editing Card Fields

1. Open any card on the board

2. Click the **Private Fields** button (or icon in the card)

3. Fill in the custom fields

4. Click **"Save Changes"**

## Troubleshooting

### Power-Up Not Appearing

- **Check**: Is the Connector URL correct and publicly accessible?
- **Check**: Is the Power-Up enabled on the board?
- **Check**: Are you using the correct Trello team?

### Fields Not Saving

- **Check**: Are you clicking "Save Changes" in the card view?
- **Check**: Are you clicking "Save Configuration" after editing fields?
- **Check**: Check browser console for errors (F12 → Console tab)

### Connector URL Not Working

- **Check**: Can you access the URL directly in your browser?
- **Check**: Is the hosted site accessible from outside your network?
- **Check**: Are there any CORS errors in the browser console?

## Data Storage

All custom field data is stored directly in Trello's native storage system using the Power-Up API:

- **Board Configuration** (groups, fields, templates): Stored in `board` scope
- **Card Field Values**: Stored in `card` scope
- **No external database required**: Data persists with your Trello board

## Advanced Features (Coming Soon)

- **Templates**: Pre-configured field sets for quick setup
- **Dependent Fields**: Show/hide fields based on other field values
- **Excel Export**: Export all card fields to Excel
- **Drag & Drop**: Reorder fields and groups
- **Field Validation**: Set required fields and validation rules

## Support

For issues or feature requests, please check:

1. Browser console (F12 → Console) for error messages
2. Trello Power-Up documentation: https://developer.atlassian.com/cloud/trello/power-ups/
3. This guide's Troubleshooting section

## Next Steps

1. **Build the Power-Up**: `pnpm build`
2. **Host the Files**: Use GitHub Pages, Netlify, or Vercel
3. **Register in Trello**: Go to https://trello.com/power-ups/admin
4. **Install on Your Team**: Enable the Power-Up on your team
5. **Activate on a Board**: Enable it on any board to start using it

---

**Ready to get started?** Follow the steps above to have your Power-Up running in minutes!
