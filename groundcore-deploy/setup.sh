#!/bin/bash

# ============================================================
# GroundCore -- One-Shot Deploy Setup
# Run this ONCE inside your GitSync folder on your phone/PC
# ============================================================

set -e

GITHUB_USER="sudosilo"
REPO_NAME="groundcore"
REMOTE_URL="https://github.com/$GITHUB_USER/$REPO_NAME.git"

echo ""
echo "================================================"
echo "  GroundCore Deploy Setup"
echo "  GitHub: $GITHUB_USER/$REPO_NAME"
echo "================================================"
echo ""

# ---- Check dependencies ----
command -v node >/dev/null 2>&1 || { echo "ERROR: Node.js not found. Install it first."; exit 1; }
command -v npm >/dev/null 2>&1  || { echo "ERROR: npm not found."; exit 1; }
command -v git >/dev/null 2>&1  || { echo "ERROR: git not found. Install it first."; exit 1; }

echo "[1/6] Dependencies confirmed."

# ---- Install Vite ----
echo "[2/6] Installing Vite..."
npm install

echo "[3/6] Test build..."
npm run build

echo "[4/6] Cleaning dist/ (Vercel will build it, we don't commit it)..."
rm -rf dist

# ---- Git init ----
echo "[5/6] Initializing git repo..."

if [ ! -d ".git" ]; then
  git init
  git branch -M main
fi

git add .
git commit -m "Initial GroundCore deploy"

# ---- Set remote ----
echo "[6/6] Setting GitHub remote..."

if git remote | grep -q "origin"; then
  git remote set-url origin "$REMOTE_URL"
else
  git remote add origin "$REMOTE_URL"
fi

echo ""
echo "================================================"
echo "  SETUP COMPLETE"
echo "================================================"
echo ""
echo "NEXT STEPS:"
echo ""
echo "  1. Create a NEW empty repo on GitHub:"
echo "     https://github.com/new"
echo "     Name it exactly: $REPO_NAME"
echo "     DO NOT add README or .gitignore (keep it empty)"
echo ""
echo "  2. Push to GitHub:"
echo "     git push -u origin main"
echo ""
echo "  3. Go to vercel.com, sign in with GitHub"
echo "     Click 'Add New Project'"
echo "     Import the $REPO_NAME repo"
echo "     Vercel will auto-detect the settings from vercel.json"
echo "     Hit Deploy"
echo ""
echo "  4. After first deploy, every GitSync push auto-redeploys."
echo ""
echo "  Your live URL will be:"
echo "  https://$REPO_NAME.vercel.app"
echo ""
