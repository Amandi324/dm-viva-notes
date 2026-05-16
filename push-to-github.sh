#!/bin/bash
# ============================================================
# 🚀 GitHub Push Script — DM Viva Notes Repository
# ============================================================
# 
# HOW TO USE:
# 1. Create a GitHub Personal Access Token:
#    → Go to https://github.com/settings/tokens
#    → Click "Generate new token (classic)"
#    → Select scopes: repo, read:org, gist
#    → Copy the token
#
# 2. Run this script:
#    chmod +x push-to-github.sh
#    ./push-to-github.sh YOUR_GITHUB_USERNAME YOUR_TOKEN
#
# Example:
#    ./push-to-github.sh rohitdeore ghp_xxxxxxxxxxxx
# ============================================================

set -e

USERNAME="${1:?❌ Error: GitHub username required. Usage: ./push-to-github.sh USERNAME TOKEN}"
TOKEN="${2:?❌ Error: GitHub token required. Usage: ./push-to-github.sh USERNAME TOKEN}"
REPO_NAME="dm-viva-notes"

echo "🚀 Pushing to GitHub..."
echo "   Username: $USERNAME"
echo "   Repo: $REPO_NAME"

# Add gh to path
export PATH="$HOME/bin:$PATH"

# Authenticate with GitHub
echo "$TOKEN" | gh auth login --with-token 2>/dev/null
echo "✅ Authenticated with GitHub"

# Create the repository on GitHub
gh repo create "$USERNAME/$REPO_NAME" --public --description "🎯 Digital Marketing & Social Media - Viva Notes & Practical Solutions | SPPU 2024 Pattern" 2>/dev/null || echo "ℹ️  Repository may already exist, continuing..."

# Set remote URL with token for authentication
cd /home/z/my-project/download/dm-viva-notes
git remote remove origin 2>/dev/null || true
git remote add origin "https://${USERNAME}:${TOKEN}@github.com/${USERNAME}/${REPO_NAME}.git"

# Push to GitHub
git push -u origin main
echo "✅ Code pushed to GitHub!"

# Enable GitHub Pages
gh repo edit --enable-issues --enable-wiki 2>/dev/null || true
echo ""
echo "🌐 To enable GitHub Pages:"
echo "   1. Go to: https://github.com/$USERNAME/$REPO_NAME/settings/pages"
echo "   2. Under 'Source', select 'Deploy from a branch'"
echo "   3. Select 'main' branch and '/ (root)' folder"
echo "   4. Click 'Save'"
echo ""
echo "   OR run this command:"
echo "   gh api repos/$USERNAME/$REPO_NAME/pages -X POST -f source.branch=main -f source.path=/"
echo ""
echo "🎯 Your website will be live at:"
echo "   https://$USERNAME.github.io/$REPO_NAME/"
echo ""
echo "🎉 Done!"
