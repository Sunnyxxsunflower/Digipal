#!/bin/zsh
# Quick test of just Digi's special-occasion dance (three pictures, twin tails and drill tails).
# They go in "preview_frames" - Digi's real frames aren't touched.
cd ~/Downloads/"DigiPal Studio"
BL=$(find ~/Library/Application\ Support/Steam/steamapps/common -type f -name Blender -path "*MacOS*" 2>/dev/null | head -1)
"$BL" -b pet.blend -P animate_pet.py -- partydance preview twintails drills 2>&1 | tee preview_log.txt
echo ""
echo "All done! You can close this window."
