#!/bin/zsh
# Renders the New Year's things for real: the top hat and the party horn in every pose, then Digi's
# special-occasion dance (plain Digi and every outfit), and copies them into DigiPal.app.
# This one takes a while - the Mac won't fall asleep meanwhile.
cd ~/Downloads/"DigiPal Studio"
BL=$(find ~/Library/Application\ Support/Steam/steamapps/common -type f -name Blender -path "*MacOS*" 2>/dev/null | head -1)
caffeinate -i "$BL" -b pet.blend -P animate_pet.py -- outfits tophat horn 2>&1 | tee render_log_ny1.txt
caffeinate -i "$BL" -b pet.blend -P animate_pet.py -- outfits partydance 2>&1 | tee render_log_ny2.txt
echo ""
if grep -q "ALL FRAMES DONE" render_log_ny1.txt && grep -q "ALL FRAMES DONE" render_log_ny2.txt; then
  rsync -a ~/Downloads/"DigiPal Studio"/pet_frames/ /Applications/DigiPal.app/Contents/Resources/pet_frames/
  echo "All done! Tell Claude. You can close this window."
else
  echo "Hmm, the render didn't finish, so Digi's app was NOT changed. Tell Claude - details are in render_log_ny1.txt and render_log_ny2.txt."
fi
