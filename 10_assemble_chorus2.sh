#!/usr/bin/env bash
set -euo pipefail

# ------------------------------------------------------------------------------
# 10_assemble_chorus2.sh
# Frame-accurate 120.00 BPM assembly for Chorus 2A & 2B (1:16.125 - 1:48.125 |
# 16 bars / 64 beats = 768 frames @ 24fps), with syllable-synced native singing
# clips (#35, #38, #40, #42) + banked 24f/12f accents, stitched onto
# act1_4_rough_cut.mp4 (1827 frames) -> act1_5_rough_cut.mp4 (2595f / 108.125s)
# and muxed with Club_Ka_Bwaal.mp3 -> act1_5_with_music.mp4.
# ------------------------------------------------------------------------------

AUDIO_FILE="${1:-Club_Ka_Bwaal.mp3}"

if [[ ! -f "act1_4_rough_cut.mp4" ]]; then
  echo "Error: act1_4_rough_cut.mp4 not found in $(pwd)"
  exit 1
fi

find_clip() {
  local prefix="$1"
  local found=""
  found=$(ls ${prefix}*.mp4 2>/dev/null | head -n 1 || true)
  echo "$found"
}

rm -rf trimmed_chorus2
mkdir -p trimmed_chorus2
> concat_chorus2.txt

# Format: "cut_id|prefix|start_time|vf_filter|target_frames"
# 21 cuts totaling exact 768 frames (384f Chorus 2A + 384f Chorus 2B = 32.000s):
SHOTS=(
  "c2a_01_34a_sub_drop|shot_02|00:00:02.00|setpts=PTS/1.0|12"
  "c2a_02_34b_dj_wide|shot_34|00:00:00.25|setpts=PTS/1.30|36"
  "c2a_03_35_doori_stride|shot_35|00:00:00.40|setpts=PTS/1.0|48"
  "c2a_04_36_underarm_spin|shot_36|00:00:00.15|setpts=PTS/1.30|48"
  "c2a_05_36b_zoya_void|shot_26b|00:00:01.00|setpts=PTS/1.0|24"
  "c2a_06_36c_footwork|shot_c1b_m1|00:00:01.75|setpts=PTS/1.0|24"
  "c2a_07_37_dual_groove|shot_37|00:00:00.25|setpts=PTS/1.15|48"
  "c2a_08_38_saath_arc|shot_38|00:00:00.12|setpts=PTS/1.0|48"
  "c2a_09_38b_aryan_void|shot_32b|00:00:01.00|setpts=PTS/1.0|24"
  "c2a_10_38c1_aryan_hit|shot_17|00:00:00.00|setpts=PTS/1.0|12"
  "c2a_11_38c2_strobe_hit|shot_10a|00:00:01.36|setpts=PTS/1.0|12"
  "c2a_12_39_spotlight_snap|shot_39|00:00:00.20|setpts=PTS/1.25|48"
  "c2b_01_40_aaja_low|shot_40|00:00:00.48|setpts=PTS/1.15|48"
  "c2b_02_41_crowd_weave|shot_41|00:00:00.20|setpts=PTS/1.15|48"
  "c2b_03_42_dilmein_arc|shot_42|00:00:00.82|setpts=PTS/1.0|48"
  "c2b_04_43a_chains_macro|shot_43|00:00:00.25|setpts=PTS/1.0|24"
  "c2b_05_43b_sub_hit|shot_02|00:00:00.00|setpts=PTS/1.0|24"
  "c2b_06_44_bar_rail|shot_44|00:00:00.25|setpts=PTS/1.15|48"
  "c2b_07_45_highfive_orbit|shot_45|00:00:00.15|setpts=PTS/1.30|48"
  "c2b_08_46_crowd_surge|shot_46|00:00:00.20|setpts=PTS/1.25|48"
  "c2b_09_47_rap2_trans|shot_47|00:00:00.20|setpts=PTS/1.25|48"
)

for entry in "${SHOTS[@]}"; do
  IFS="|" read -r cut_id prefix start vf_filter frames <<< "$entry"
  input_file=$(find_clip "$prefix")

  if [[ -z "$input_file" ]]; then
    echo "Error: Could not find file matching ${prefix}*.mp4"
    exit 1
  fi

  out_file="trimmed_chorus2/${cut_id}_cut.mp4"
  echo "Processing $cut_id from $input_file ($start, $vf_filter -> ${frames} frames)..."

  ffmpeg -y -hide_banner -loglevel error \
    -ss "$start" -i "$input_file" \
    -vf "$vf_filter" -r 24 -frames:v "$frames" \
    -c:v libx264 -crf 18 -preset fast -pix_fmt yuv420p -an \
    "$out_file"

  echo "file '$out_file'" >> concat_chorus2.txt
done

echo "Stitching Chorus 2A/2B rough cut..."
ffmpeg -y -hide_banner -loglevel error \
  -f concat -safe 0 -i concat_chorus2.txt \
  -c copy chorus2_rough_cut.mp4
echo "Created chorus2_rough_cut.mp4 (768 frames / 32.000s)"

printf "file 'act1_4_rough_cut.mp4'\nfile 'chorus2_rough_cut.mp4'\n" > concat_act1_5.txt
ffmpeg -y -hide_banner -loglevel error \
  -f concat -safe 0 -i concat_act1_5.txt \
  -c copy act1_5_rough_cut.mp4
echo "Created act1_5_rough_cut.mp4 (2595 frames / 108.125s)"

if [[ -f "$AUDIO_FILE" ]]; then
  ffmpeg -y -hide_banner -loglevel error \
    -i act1_5_rough_cut.mp4 -i "$AUDIO_FILE" \
    -c:v copy -c:a aac -shortest act1_5_with_music.mp4
  echo "Created act1_5_with_music.mp4"
else
  echo "Note: '$AUDIO_FILE' not found; skipped audio mux."
fi
