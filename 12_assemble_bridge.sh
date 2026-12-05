#!/usr/bin/env bash
set -euo pipefail

# ------------------------------------------------------------------------------
# 12_assemble_bridge.sh
# Frame-accurate 120.00 BPM assembly for Bridge & Title Drop (2:02.125 - 2:18.125
# | 8 bars / 32 beats = 384 frames @ 24fps), using banked shot_c1b_4_15ad0386.mp4
# (72f) + 7 new Bridge clips (#55, #56, #57, #58, #60, #61, #62) with
# syllable-synced native singing (#55, #57, #61), stitched onto
# act1_6_rough_cut.mp4 (2931 frames) -> act1_7_rough_cut.mp4 (3315f / 138.125s)
# and muxed with Club_Ka_Bwaal.mp3 -> act1_7_with_music.mp4.
# ------------------------------------------------------------------------------

AUDIO_FILE="${1:-Club_Ka_Bwaal.mp3}"

if [[ ! -f "act1_6_rough_cut.mp4" ]]; then
  echo "Error: act1_6_rough_cut.mp4 not found in $(pwd)"
  exit 1
fi

find_clip() {
  local prefix="$1"
  local found=""
  found=$(ls ${prefix}*.mp4 2>/dev/null | head -n 1 || true)
  echo "$found"
}

rm -rf trimmed_bridge
mkdir -p trimmed_bridge
> concat_bridge.txt

# Format: "cut_id|prefix|start_time|vf_filter|target_frames"
# 8 cuts totaling exact 384 frames (16.000s):
SHOTS=(
  "br_01_55_mezzanine_ab_to|shot_55|00:00:00.80|setpts=PTS/1.02|48"
  "br_02_56_alabaster_stair|shot_56|00:00:00.15|setpts=PTS/1.35|48"
  "br_03_57_fluted_khayal|shot_57|00:00:00.64|setpts=PTS/1.16|48"
  "br_04_58_crimson_boots|shot_58|00:00:00.25|setpts=PTS/1.15|24"
  "br_05_59_c1b4_reentry|shot_c1b_4|00:00:00.00|setpts=PTS/1.0|72"
  "br_06_60_spotlight_arc|shot_60|00:00:00.15|setpts=PTS/1.35|48"
  "br_07_61_title_bwaal|shot_61|00:00:01.04|setpts=PTS/0.98|48"
  "br_08_62_laser_pullback|shot_62|00:00:00.15|setpts=PTS/1.35|48"
)

for entry in "${SHOTS[@]}"; do
  IFS="|" read -r cut_id prefix start vf_filter frames <<< "$entry"
  input_file=$(find_clip "$prefix")

  if [[ -z "$input_file" ]]; then
    echo "Error: Could not find file matching ${prefix}*.mp4"
    exit 1
  fi

  out_file="trimmed_bridge/${cut_id}_cut.mp4"
  echo "Processing $cut_id from $input_file ($start, $vf_filter -> ${frames} frames)..."

  ffmpeg -y -hide_banner -loglevel error \
    -ss "$start" -i "$input_file" \
    -vf "$vf_filter" -r 24 -frames:v "$frames" \
    -c:v libx264 -crf 18 -preset fast -pix_fmt yuv420p -an \
    "$out_file"

  echo "file '$out_file'" >> concat_bridge.txt
done

echo "Stitching Bridge rough cut..."
ffmpeg -y -hide_banner -loglevel error \
  -f concat -safe 0 -i concat_bridge.txt \
  -c copy bridge_rough_cut.mp4
echo "Created bridge_rough_cut.mp4 (384 frames / 16.000s)"

printf "file 'act1_6_rough_cut.mp4'\nfile 'bridge_rough_cut.mp4'\n" > concat_act1_7.txt
ffmpeg -y -hide_banner -loglevel error \
  -f concat -safe 0 -i concat_act1_7.txt \
  -c copy act1_7_rough_cut.mp4
echo "Created act1_7_rough_cut.mp4 (3315 frames / 138.125s)"

if [[ -f "$AUDIO_FILE" ]]; then
  ffmpeg -y -hide_banner -loglevel error \
    -i act1_7_rough_cut.mp4 -i "$AUDIO_FILE" \
    -c:v copy -c:a aac -shortest act1_7_with_music.mp4
  echo "Created act1_7_with_music.mp4"
else
  echo "Note: '$AUDIO_FILE' not found; skipped audio mux."
fi
