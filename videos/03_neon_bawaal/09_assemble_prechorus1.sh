#!/usr/bin/env bash
set -euo pipefail

# ------------------------------------------------------------------------------
# 09_assemble_prechorus1.sh
# Frame-accurate 120.00 BPM assembly for Pre-Chorus 1 (1:04.125 - 1:16.125 |
# 6 bars / 24 beats = 288 frames @ 24fps), with syllable-synced native singing
# clips (#28, #31), stitched onto act1_3_rough_cut.mp4 (1539 frames)
# -> act1_4_rough_cut.mp4 (1827f / 76.125s) and muxed with Club_Ka_Bwaal.mp3
# -> act1_4_with_music.mp4.
# ------------------------------------------------------------------------------

AUDIO_FILE="${1:-Club_Ka_Bwaal.mp3}"

if [[ ! -f "act1_3_rough_cut.mp4" ]]; then
  echo "Error: act1_3_rough_cut.mp4 not found in $(pwd)"
  exit 1
fi

find_clip() {
  local prefix="$1"
  local found=""
  found=$(ls ${prefix}*.mp4 2>/dev/null | head -n 1 || true)
  echo "$found"
}

rm -rf trimmed_prechorus1
mkdir -p trimmed_prechorus1
> concat_prechorus1.txt

# Format: "cut_id|prefix|start_time|vf_filter|target_frames"
# 7 cuts totaling exact 288 frames (12.000s):
SHOTS=(
  "pc1_01_28_ots_baahon|shot_28|00:00:00.92|setpts=PTS/1.02|48"
  "pc1_02_29_orbit_spin|shot_29|00:00:00.15|setpts=PTS/1.30|48"
  "pc1_03_30_crane_float|shot_30|00:00:00.25|setpts=PTS/1.0|48"
  "pc1_04_32a_macro_sleeve|shot_32a|00:00:00.30|setpts=PTS/1.20|24"
  "pc1_05_32b_aryan_void|shot_32b|00:00:00.00|setpts=PTS/1.0|24"
  "pc1_06_33_riser_pullback|shot_33|00:00:00.15|setpts=PTS/1.30|48"
  "pc1_07_31_zoya_maza|shot_31|00:00:00.15|setpts=PTS/1.35|48"
)

for entry in "${SHOTS[@]}"; do
  IFS="|" read -r cut_id prefix start vf_filter frames <<< "$entry"
  input_file=$(find_clip "$prefix")

  if [[ -z "$input_file" ]]; then
    echo "Error: Could not find file matching ${prefix}*.mp4"
    exit 1
  fi

  out_file="trimmed_prechorus1/${cut_id}_cut.mp4"
  echo "Processing $cut_id from $input_file ($start, $vf_filter -> ${frames} frames)..."

  ffmpeg -y -hide_banner -loglevel error \
    -ss "$start" -i "$input_file" \
    -vf "$vf_filter" -r 24 -frames:v "$frames" \
    -c:v libx264 -crf 18 -preset fast -pix_fmt yuv420p -an \
    "$out_file"

  echo "file '$out_file'" >> concat_prechorus1.txt
done

echo "Stitching Pre-Chorus 1 rough cut..."
ffmpeg -y -hide_banner -loglevel error \
  -f concat -safe 0 -i concat_prechorus1.txt \
  -c copy prechorus1_rough_cut.mp4
echo "Created prechorus1_rough_cut.mp4 (288 frames / 12.000s)"

printf "file 'act1_3_rough_cut.mp4'\nfile 'prechorus1_rough_cut.mp4'\n" > concat_act1_4.txt
ffmpeg -y -hide_banner -loglevel error \
  -f concat -safe 0 -i concat_act1_4.txt \
  -c copy act1_4_rough_cut.mp4
echo "Created act1_4_rough_cut.mp4 (1827 frames / 76.125s)"

if [[ -f "$AUDIO_FILE" ]]; then
  ffmpeg -y -hide_banner -loglevel error \
    -i act1_4_rough_cut.mp4 -i "$AUDIO_FILE" \
    -c:v copy -c:a aac -shortest act1_4_with_music.mp4
  echo "Created act1_4_with_music.mp4"
else
  echo "Note: '$AUDIO_FILE' not found; skipped audio mux."
fi
