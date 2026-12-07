#!/bin/zsh
# Quick test of the magic wand (a few poses), with twin tails and drill tails.
# The pictures go in "preview_frames" - Digi's real frames aren't touched.
cd ~/Downloads/"DigiPal Studio"
BL=$(find ~/Library/Application\ Support/Steam/steamapps/common -type f -name Blender -path "*MacOS*" 2>/dev/null | head -1)
"$BL" -b pet.blend -P animate_pet.py -- outfits preview wand twintails drills 2>&1 | tee preview_log.txt
echo ""
echo "All done! You can close this window."
