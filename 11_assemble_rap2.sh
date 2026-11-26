#!/usr/bin/env bash
set -euo pipefail

# ------------------------------------------------------------------------------
# 11_assemble_rap2.sh
# Frame-accurate 120.00 BPM assembly for Rap Verse 2 (1:48.125 - 2:02.125 |
# 7 bars / 28 beats = 336 frames @ 24fps), breaking out of the cyan-magenta
# dancefloor loop into @loc_marble_bar, VIP velvet booth, and neon glass
# corridor with syllable-synced native rap clips (#48, #50, #51, #52, #54) +
# banked 24f hits (shot_43, shot_32b), stitched onto act1_5_rough_cut.mp4
# (2595 frames) -> act1_6_rough_cut.mp4 (2931f / 122.125s) and muxed with
# Club_Ka_Bwaal.mp3 -> act1_6_with_music.mp4.
# ------------------------------------------------------------------------------

AUDIO_FILE="${1:-Club_Ka_Bwaal.mp3}"

if [[ ! -f "act1_5_rough_cut.mp4" ]]; then
  echo "Error: act1_5_rough_cut.mp4 not found in $(pwd)"
  exit 1
fi

find_clip() {
  local prefix="$1"
  local found=""
  found=$(ls ${prefix}*.mp4 2>/dev/null | head -n 1 || true)
  echo "$found"
}

rm -rf trimmed_rap2
mkdir -p trimmed_rap2
> concat_rap2.txt

# Format: "cut_id|prefix|start_time|vf_filter|target_frames"
# 8 cuts totaling exact 336 frames (14.000s):
SHOTS=(
  "rap2_01_48_marble_bar|shot_48|00:00:00.45|setpts=PTS/1.05|48"
  "rap2_02_49_vip_toast|shot_49|00:00:00.15|setpts=PTS/1.25|48"
  "rap2_03_50_bar_tease|shot_50|00:00:00.00|setpts=PTS/1.10|48"
  "rap2_04_51_corridor_walk|shot_51|00:00:00.05|setpts=PTS/1.30|48"
  "rap2_05_52_bar_duo_slam|shot_52|00:00:00.38|setpts=PTS/1.12|48"
  "rap2_06_53a_chains_macro|shot_43|00:00:02.00|setpts=PTS/1.0|24"
  "rap2_07_53b_aryan_void|shot_32b|00:00:02.00|setpts=PTS/1.0|24"
  "rap2_08_54_vip_pullback|shot_54|00:00:00.72|setpts=PTS/1.0|48"
)

for entry in "${SHOTS[@]}"; do
  IFS="|" read -r cut_id prefix start vf_filter frames <<< "$entry"
  input_file=$(find_clip "$prefix")

  if [[ -z "$input_file" ]]; then
    echo "Error: Could not find file matching ${prefix}*.mp4"
    exit 1
  fi

  out_file="trimmed_rap2/${cut_id}_cut.mp4"
  echo "Processing $cut_id from $input_file ($start, $vf_filter -> ${frames} frames)..."

  ffmpeg -y -hide_banner -loglevel error \
    -ss "$start" -i "$input_file" \
    -vf "$vf_filter" -r 24 -frames:v "$frames" \
    -c:v libx264 -crf 18 -preset fast -pix_fmt yuv420p -an \
    "$out_file"

  echo "file '$out_file'" >> concat_rap2.txt
done

echo "Stitching Rap Verse 2 rough cut..."
ffmpeg -y -hide_banner -loglevel error \
  -f concat -safe 0 -i concat_rap2.txt \
  -c copy rap2_rough_cut.mp4
echo "Created rap2_rough_cut.mp4 (336 frames / 14.000s)"

printf "file 'act1_5_rough_cut.mp4'\nfile 'rap2_rough_cut.mp4'\n" > concat_act1_6.txt
ffmpeg -y -hide_banner -loglevel error \
  -f concat -safe 0 -i concat_act1_6.txt \
  -c copy act1_6_rough_cut.mp4
echo "Created act1_6_rough_cut.mp4 (2931 frames / 122.125s)"

if [[ -f "$AUDIO_FILE" ]]; then
  ffmpeg -y -hide_banner -loglevel error \
    -i act1_6_rough_cut.mp4 -i "$AUDIO_FILE" \
    -c:v copy -c:a aac -shortest act1_6_with_music.mp4
  echo "Created act1_6_with_music.mp4"
else
  echo "Note: '$AUDIO_FILE' not found; skipped audio mux."
fi
