#!/bin/zsh
# Quick test of the two rewards: the water bottle (a few poses) and floating meditation, with twin
# tails and drill tails. They go in "preview_frames" - Digi's real frames aren't touched.
cd ~/Downloads/"DigiPal Studio"
BL=$(find ~/Library/Application\ Support/Steam/steamapps/common -type f -name Blender -path "*MacOS*" 2>/dev/null | head -1)
"$BL" -b pet.blend -P animate_pet.py -- outfits preview bottle twintails drills 2>&1 | tee preview_log.txt
"$BL" -b pet.blend -P animate_pet.py -- meditatefloat preview twintails drills 2>&1 | tee -a preview_log.txt
echo ""
echo "All done! You can close this window."
