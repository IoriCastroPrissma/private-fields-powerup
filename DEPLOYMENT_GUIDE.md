# Private Fields Power-Up - Complete Deployment Guide

## Table of Contents
1. [Overview](#overview)
2. [Prerequisites](#prerequisites)
3. [Step 1: Prepare the Build](#step-1-prepare-the-build)
4. [Step 2: Host the Power-Up](#step-2-host-the-power-up)
5. [Step 3: Register in Trello](#step-3-register-in-trello)
6. [Step 4: Install on Your Team](#step-4-install-on-your-team)
7. [Step 5: Activate on a Board](#step-5-activate-on-a-board)
8. [Step 6: Start Using It](#step-6-start-using-it)
9. [Troubleshooting](#troubleshooting)

---

## Overview

This guide will walk you through every step of getting the **Private Fields** Power-Up running in your Trello workspace. The process takes about 15-20 minutes.

**What you'll need:**
- A Trello account with admin access to a team
- A GitHub account (or another hosting service)
- About 15 minutes of your time

**What you'll get:**
- A fully functional Power-Up for creating unlimited custom fields in Trello cards
- The ability to organize fields into groups
- Support for 7 different field types

---

## Prerequisites

### 1. Trello Account
- You need a Trello account (free or paid)
- You need **admin access** to a Trello Team to create custom Power-Ups
- If you don't have a team, create one at https://trello.com/teams

### 2. GitHub Account (for GitHub Pages hosting)
- Go to https://github.com/signup if you don't have one
- It's free and takes 2 minutes

### 3. Node.js (Already Installed)
- The build has already been done for you
- The files are ready in `/home/ubuntu/private-fields-powerup/dist/public/`

---

## Step 1: Prepare the Build

The Power-Up has already been built! The files are ready to deploy.

**Verify the build files exist:**

```bash
ls -la /home/ubuntu/private-fields-powerup/dist/public/
```

You should see:
- `index.html` (the main file)
- `manifest.json` (Power-Up configuration)
- `assets/` folder (CSS and JavaScript)
- `__manus__/` folder (internal files)

✅ **Build is ready!**

---

## Step 2: Host the Power-Up

You need to put these files on the internet so Trello can access them. Here are 3 options:

### Option A: GitHub Pages (Recommended - Free & Easy)

#### Step 2A.1: Create a GitHub Repository

1. Go to https://github.com/new
2. Fill in:
   - **Repository name**: `private-fields-powerup`
   - **Description**: "Trello Power-Up for unlimited custom fields"
   - **Visibility**: Public (required for GitHub Pages)
3. Click **"Create repository"**

#### Step 2A.2: Clone and Upload Files

Open your terminal and run:

```bash
# Clone the repository
git clone https://github.com/YOUR_USERNAME/private-fields-powerup.git
cd private-fields-powerup

# Copy the built Power-Up files
cp -r /home/ubuntu/private-fields-powerup/dist/public/* .

# Create .nojekyll file (allows folders starting with _)
touch .nojekyll

# Add all files
git add .

# Commit
git commit -m "Initial Power-Up deployment"

# Push to GitHub
git push origin main
```

#### Step 2A.3: Enable GitHub Pages

1. Go to your repository on GitHub
2. Click **Settings** (top right)
3. Scroll down to **"Pages"** section
4. Under "Build and deployment":
   - Source: **Deploy from a branch**
   - Branch: **main**
   - Folder: **/ (root)**
5. Click **Save**

Wait 1-2 minutes for GitHub to deploy.

#### Step 2A.4: Get Your URL

Your Power-Up will be available at:
```
https://YOUR_USERNAME.github.io/private-fields-powerup/index.html
```

Example: `https://john-doe.github.io/private-fields-powerup/index.html`

**Save this URL - you'll need it in Step 3!**

---

### Option B: Netlify (Auto-Deploy)

#### Step 2B.1: Connect GitHub to Netlify

1. Go to https://netlify.com
2. Click **"Add new site"** → **"Import an existing project"**
3. Choose **GitHub**
4. Authorize Netlify to access your GitHub account
5. Select your `private-fields-powerup` repository

#### Step 2B.2: Configure Build Settings

1. Build command: `pnpm build`
2. Publish directory: `dist/public`
3. Click **"Deploy site"**

Wait for deployment to complete (usually 1-2 minutes).

#### Step 2B.3: Get Your URL

Your URL will be something like:
```
https://your-site-name.netlify.app/index.html
```

**Save this URL - you'll need it in Step 3!**

---

### Option C: Vercel

#### Step 2C.1: Import to Vercel

1. Go to https://vercel.com
2. Click **"Add New..."** → **"Project"**
3. Import your GitHub repository
4. Select `private-fields-powerup`

#### Step 2C.2: Configure

1. Output directory: `dist/public`
2. Click **"Deploy"**

#### Step 2C.3: Get Your URL

Your URL will be:
```
https://your-project-name.vercel.app/index.html
```

**Save this URL - you'll need it in Step 3!**

---

## Step 3: Register in Trello

Now you'll register your Power-Up with Trello.

### Step 3.1: Go to Power-Ups Admin

1. Open https://trello.com/power-ups/admin
2. You should see a list of your Power-Ups (probably empty)

### Step 3.2: Create New Power-Up

1. Click **"Create a New Power-Up"**
2. If this is your first time, you'll need to accept the **"Joint Developer Agreement"**
   - Read it and click **"I Agree"**

### Step 3.3: Fill in the Form

Fill in the following:

| Field | Value |
|-------|-------|
| **Name** | Private Fields |
| **Description** | Create unlimited custom fields in Trello cards with groups, templates, and advanced features |
| **Support Email** | your-email@example.com |
| **Connector URL** | Your URL from Step 2 (e.g., `https://YOUR_USERNAME.github.io/private-fields-powerup/index.html`) |

### Step 3.4: Create

1. Click **"Create"**
2. You'll see a success message with your **Power-Up ID**
3. **Save this ID** - you might need it later

✅ **Power-Up is now registered!**

---

## Step 4: Install on Your Team

Now you'll enable the Power-Up on your Trello team.

### Step 4.1: Go to Your Board

1. Open any Trello board in the team where you want to use the Power-Up
2. Look for the **Power-Ups** button (usually top right)

### Step 4.2: Find Private Fields

1. Click **Power-Ups**
2. Click **"Custom"** section
3. Search for **"Private Fields"**

### Step 4.3: Enable It

1. Click on **"Private Fields"**
2. Click **"Enable"** or **"Add"**

✅ **Power-Up is now installed on your team!**

---

## Step 5: Activate on a Board

### Step 5.1: Open a Board

1. Go to any Trello board in your team
2. Click **Power-Ups** (top right)

### Step 5.2: Enable Private Fields

1. Search for **"Private Fields"** in the Custom section
2. Click **"Enable"**

You should now see the **Private Fields** button appear in your board's toolbar.

✅ **Power-Up is now active on this board!**

---

## Step 6: Start Using It

### Step 6.1: Configure Fields

1. Click the **Private Fields** button on your board
2. Go to the **"Board Settings"** tab
3. Create your first **Field Group** (e.g., "Project Info")
4. Add **Custom Fields** to the group
5. Click **"Save Configuration"**

### Step 6.2: Edit Card Fields

1. Open any card on the board
2. Click the **Private Fields** button
3. Go to the **"Card View"** tab
4. Fill in your custom fields
5. Click **"Save Changes"**

✅ **You're all set!**

---

## Troubleshooting

### Power-Up Not Appearing

**Problem**: I don't see "Private Fields" in the Custom Power-Ups list.

**Solutions**:
1. Make sure you're in the correct team (where you registered the Power-Up)
2. Try refreshing the page (Ctrl+R or Cmd+R)
3. Check that the Connector URL is correct and accessible
4. Wait 5 minutes after registration for Trello to sync

### Connector URL Error

**Problem**: "Invalid Connector URL" when registering.

**Solutions**:
1. Make sure the URL is correct (copy-paste it)
2. Test the URL in your browser - it should load the Power-Up
3. Make sure the repository is public (for GitHub Pages)
4. Wait 5 minutes after enabling GitHub Pages

### Fields Not Saving

**Problem**: I fill in fields but they don't save.

**Solutions**:
1. Make sure you click **"Save Changes"** in the card view
2. Check your browser console for errors (F12 → Console)
3. Try refreshing the page
4. Make sure you have permission to edit the card

### Board Settings Not Loading

**Problem**: Board Settings tab is blank or shows an error.

**Solutions**:
1. Refresh the page
2. Check browser console (F12 → Console) for errors
3. Make sure you're an admin of the board
4. Try disabling and re-enabling the Power-Up

### Still Having Issues?

1. **Check the browser console** (F12 → Console tab)
   - Look for red error messages
   - Copy the error and search for it

2. **Verify the Connector URL**
   - Open it in your browser
   - It should load without errors

3. **Check Trello's status**
   - Go to https://status.trello.com
   - Make sure Trello is not having issues

4. **Review the INSTALLATION_GUIDE.md**
   - It has more detailed information

---

## What's Next?

After installation, you can:

1. **Create Field Groups** - Organize your fields logically
2. **Add Custom Fields** - Choose from 7 different field types
3. **Fill Card Data** - Edit field values in each card
4. **Coming Soon**:
   - Templates for quick setup
   - Dependent fields (show/hide based on values)
   - Excel export
   - Drag & drop reordering

---

## Summary

You've successfully:

✅ Built the Power-Up
✅ Hosted it online
✅ Registered it with Trello
✅ Installed it on your team
✅ Activated it on a board
✅ Started using it!

**Congratulations! Your Private Fields Power-Up is now live!** 🎉

---

## Support

For more information:
- **Installation Guide**: See `INSTALLATION_GUIDE.md`
- **Quick Start**: See `QUICK_START.md`
- **Trello Docs**: https://developer.atlassian.com/cloud/trello/power-ups/
- **GitHub Pages Help**: https://docs.github.com/en/pages

---

**Questions or issues?** Double-check the Troubleshooting section above, or review the detailed guides.
