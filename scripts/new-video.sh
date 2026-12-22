#!/usr/bin/env bash
# new-video.sh — start a new video project with Mel's file naming rule.
#
# Naming rule:  YouTubeChannel_Video#_VideoName
#   Example:    MelColeAIEd_Video03_Build-Your-Team
# Supporting files keep the same stem and add a suffix:
#   MelColeAIEd_Video03_Build-Your-Team_Thumbnail.jpg
#   MelColeAIEd_Video03_Build-Your-Team_Captions.srt
#
# What this script does (and nothing else):
#   1. Creates ONE new folder named with the rule above.
#   2. Drops a small README inside it to hold the video's links and status.
# It never deletes, moves, or overwrites anything. If the folder already
# exists, it stops and tells you.
#
# How to use it:
#   ./new-video.sh MelColeAIEd 03 Build-Your-Team
#   (channel prefix) (video number) (short name, dashes instead of spaces)
#
# Channel prefixes Mel uses:
#   MelColeAIEd_                  MelCole AI Ed
#   WalletWomen_                  Wallet Women
#   CalculatingCathy_             Calculating Cathy
#   HealThroughYogaAndMassage_    Heal Through Yoga and Massage

set -euo pipefail

if [ "$#" -ne 3 ]; then
  echo "Usage: $0 <ChannelPrefix> <VideoNumber> <ShortName>"
  echo "Example: $0 MelColeAIEd 03 Build-Your-Team"
  exit 1
fi

CHANNEL="$1"
NUMBER="$2"
NAME="$3"

# Zero-pad a one-digit number so Video3 becomes Video03.
if [ "${#NUMBER}" -eq 1 ]; then
  NUMBER="0${NUMBER}"
fi

STEM="${CHANNEL}_Video${NUMBER}_${NAME}"

if [ -e "$STEM" ]; then
  echo "Stop: '$STEM' already exists. Nothing was changed."
  exit 1
fi

mkdir "$STEM"

cat > "$STEM/README.md" <<EOF
# $STEM

- **Status:** packaged / editing / validating / approved / scheduled / live
- **Source recording:**
- **Finished video:**
- **Thumbnail:** ${STEM}_Thumbnail
- **Captions:** ${STEM}_Captions.srt
- **Live link:**
- **Approved by / on:**
EOF

echo "Created folder: $STEM"
echo "Put the video, ${STEM}_Thumbnail, and ${STEM}_Captions.srt in it as they are finished."
