#!/bin/zsh
# Renders the magic wand for real, in every pose, and copies it into DigiPal.app.
# The Mac won't fall asleep meanwhile.
cd ~/Downloads/"DigiPal Studio"
BL=$(find ~/Library/Application\ Support/Steam/steamapps/common -type f -name Blender -path "*MacOS*" 2>/dev/null | head -1)
caffeinate -i "$BL" -b pet.blend -P animate_pet.py -- outfits wand 2>&1 | tee render_log_wand.txt
echo ""
if grep -q "ALL FRAMES DONE" render_log_wand.txt; then
  rsync -a ~/Downloads/"DigiPal Studio"/pet_frames/ /Applications/DigiPal.app/Contents/Resources/pet_frames/
  echo "All done! Tell Claude. You can close this window."
else
  echo "Hmm, the render didn't finish, so Digi's app was NOT changed. Tell Claude - details are in render_log_wand.txt."
fi
