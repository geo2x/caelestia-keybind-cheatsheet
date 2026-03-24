# 📦 GitHub Release Instructions

This guide will help you upload the Caelestia Keybind Cheatsheet to GitHub as a public release.

---

## Prerequisites

- GitHub account
- Git installed and configured
- SSH key or personal access token set up for GitHub

---

## Step 1: Create GitHub Repository

1. Go to [github.com](https://github.com) and sign in
2. Click the **+** icon in the top right → **New repository**
3. Configure repository:
   - **Name:** `caelestia-keybind-cheatsheet`
   - **Description:** `🎨 Dynamic keybind cheatsheet for Caelestia with automatic color scheme integration`
   - **Visibility:** ✅ **Public**
   - **Initialize:** ❌ Do NOT initialize with README (we already have one)
   - **License:** ❌ Do NOT add license (we already have MIT)
4. Click **Create repository**

---

## Step 2: Connect Local Repository to GitHub

```bash
cd ~/caelestia-keybind-cheatsheet

# Add GitHub as remote (replace YOUR-USERNAME with your GitHub username)
git remote add origin git@github.com:YOUR-USERNAME/caelestia-keybind-cheatsheet.git

# Or use HTTPS instead:
# git remote add origin https://github.com/YOUR-USERNAME/caelestia-keybind-cheatsheet.git

# Verify remote is set
git remote -v
```

---

## Step 3: Push to GitHub

```bash
# Rename branch to main (GitHub's default)
git branch -M main

# Push code and tags to GitHub
git push -u origin main
git push origin --tags
```

---

## Step 4: Create GitHub Release

### Option A: Via GitHub Web Interface (Recommended)

1. Go to your repository on GitHub
2. Click **Releases** in the right sidebar
3. Click **Create a new release**
4. Configure release:
   - **Tag:** Select `v1.0.0` (already exists)
   - **Release title:** `🎨 v1.0.0 - Initial Release`
   - **Description:** Copy content from `.github-release-notes.md` file
5. Attach release artifacts:
   - Click **Attach binaries**
   - Upload `../caelestia-keybind-cheatsheet-v1.0.0.tar.gz`
   - Upload `../caelestia-keybind-cheatsheet-v1.0.0.zip`
6. Check ✅ **Set as the latest release**
7. Click **Publish release**

### Option B: Via GitHub CLI

```bash
# Install GitHub CLI if not installed
# Arch: sudo pacman -S github-cli
# Then authenticate: gh auth login

cd ~/caelestia-keybind-cheatsheet

# Create release with artifacts
gh release create v1.0.0 \
  ../caelestia-keybind-cheatsheet-v1.0.0.tar.gz \
  ../caelestia-keybind-cheatsheet-v1.0.0.zip \
  --title "🎨 v1.0.0 - Initial Release" \
  --notes-file .github-release-notes.md
```

---

## Step 5: Update README Links

After creating the repository, update these links in README.md:

```bash
cd ~/caelestia-keybind-cheatsheet

# Replace YOUR-USERNAME with your actual GitHub username
sed -i 's/YOUR-USERNAME/YOUR_ACTUAL_USERNAME/g' README.md

# Commit and push the update
git add README.md
git commit -m "docs: Update GitHub username in README"
git push origin main
```

---

## Step 6: Configure Repository Settings

1. Go to repository **Settings**
2. **General:**
   - Add topics: `hyprland`, `caelestia`, `wayland`, `rofi`, `linux`, `keybindings`, `theme`
   - Check ✅ **Releases** under Features
3. **Security:**
   - Enable **Dependabot alerts** (if available)
   - Consider adding **SECURITY.md** to security tab (already in repo)

---

## Step 7: Add Repository Metadata

Create a `.github` directory with useful configs:

```bash
mkdir -p .github/ISSUE_TEMPLATE

# Bug report template
cat > .github/ISSUE_TEMPLATE/bug_report.md << 'EOF'
---
name: Bug Report
about: Report a bug or issue
title: '[BUG] '
labels: bug
---

**Describe the bug**
A clear description of what the bug is.

**To Reproduce**
Steps to reproduce:
1. ...
2. ...

**Expected behavior**
What you expected to happen.

**Environment**
- OS: [e.g., Arch Linux]
- Shell: [e.g., bash 5.2]
- Caelestia version: [e.g., latest]

**Additional context**
Any other information.
EOF

# Feature request template
cat > .github/ISSUE_TEMPLATE/feature_request.md << 'EOF'
---
name: Feature Request
about: Suggest a new feature
title: '[FEATURE] '
labels: enhancement
---

**Feature description**
What feature would you like to see?

**Use case**
Why would this be useful?

**Alternatives considered**
Any alternative solutions you've thought about.
EOF

# Commit templates
git add .github/
git commit -m "chore: Add GitHub issue templates"
git push origin main
```

---

## Step 8: Verify Everything

✅ Checklist:
- [ ] Repository is public
- [ ] Code is pushed to main branch
- [ ] Tag v1.0.0 exists on GitHub
- [ ] Release v1.0.0 is published
- [ ] Release artifacts (.tar.gz and .zip) are attached
- [ ] README displays correctly
- [ ] LICENSE is visible
- [ ] SECURITY.md is accessible
- [ ] Topics/tags are added
- [ ] All links work

---

## Security Verification

After release, verify security:

```bash
# Check for exposed secrets (should return nothing)
cd ~/caelestia-keybind-cheatsheet
git log --all --full-history -- '*' | grep -i "password\|secret\|token\|key" || echo "✅ No secrets found"

# Verify file permissions in archive
tar -tzf ../caelestia-keybind-cheatsheet-v1.0.0.tar.gz | head -20
```

---

## Promoting Your Release

### Share on:
1. **Caelestia Community** - Tag @danth and Caelestia users
2. **r/hyprland** - Reddit community
3. **r/unixporn** - Show off the dynamic theming
4. **Hyprland Discord** - Share in appropriate channels
5. **Twitter/X** - Use hashtags: #Hyprland #Wayland #Linux

### Sample Announcement:

```
🎨 Just released Caelestia Keybind Cheatsheet v1.0.0!

A dynamic keybind overlay for Caelestia with:
✨ Automatic color scheme integration
🔒 Security hardened (full audit passed)
📋 Comprehensive keybind display
🚀 One-command installation

Developed by AIPTO ACH Research Division
GitHub: https://github.com/geo2x/caelestia-keybind-cheatsheet

#Hyprland #Caelestia #Wayland #OpenSource
```

---

## Maintenance

### For Future Updates:

```bash
# Make changes, then:
git add .
git commit -m "feat: Your feature description"
git push origin main

# Create new version
git tag -a v1.1.0 -m "Version 1.1.0 - Feature updates"
git push origin v1.1.0

# Create new release on GitHub following Step 4
```

---

## Support & Issues

- **Issues:** Use GitHub Issues for bug reports
- **Security:** Email maintainer for security issues (don't open public issues)
- **Contributions:** See CONTRIBUTING.md for guidelines

---

## Quick Reference Commands

```bash
# Clone repository
git clone https://github.com/YOUR-USERNAME/caelestia-keybind-cheatsheet.git

# Install
cd caelestia-keybind-cheatsheet
./install.sh

# Uninstall
./uninstall.sh

# Update
git pull origin main
./install.sh
```

---

**🎉 Congratulations! Your secure, open-source project is now live on GitHub!**

**Developed by AIPTO ACH Research Division**  
*Advanced Computing & Human-AI Collaboration Research*

Open Source | MIT License
