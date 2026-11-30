#!/bin/zsh
# Renders the two rewards for real: the water bottle in every pose where her hands are free, and
# floating meditation (plain Digi and every outfit), then copies them into DigiPal.app.
# This one takes a while - the Mac won't fall asleep meanwhile.
cd ~/Downloads/"DigiPal Studio"
BL=$(find ~/Library/Application\ Support/Steam/steamapps/common -type f -name Blender -path "*MacOS*" 2>/dev/null | head -1)
caffeinate -i "$BL" -b pet.blend -P animate_pet.py -- outfits bottle 2>&1 | tee render_log.txt
caffeinate -i "$BL" -b pet.blend -P animate_pet.py -- outfits meditatefloat 2>&1 | tee render_log2.txt
echo ""
if grep -q "ALL FRAMES DONE" render_log.txt && grep -q "ALL FRAMES DONE" render_log2.txt; then
  rsync -a ~/Downloads/"DigiPal Studio"/pet_frames/ /Applications/DigiPal.app/Contents/Resources/pet_frames/
  echo "All done! Tell Claude. You can close this window."
else
  echo "Hmm, the render didn't finish, so Digi's app was NOT changed. Tell Claude - details are in render_log.txt and render_log2.txt."
fi
