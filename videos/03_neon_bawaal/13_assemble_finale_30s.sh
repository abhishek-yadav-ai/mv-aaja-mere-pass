#!/usr/bin/env bash
set -euo pipefail

# ------------------------------------------------------------------------------
# 13_assemble_finale_30s.sh (Patched — Zero Drift Hybrid Assembly)
# Keeps clean 720p Rooftop segments from flowmusic_30s_finale_720p.mp4
# (2:22.125-2:34.125 [288f], 2:37.125-2:38.125 [24f], 2:41.125-2:46.125 [120f])
# and replaces drifted Zoya close-ups & circle-wipe (0:00-0:04, 0:16-0:19,
# 0:20-0:23, 0:28-0:30) with verified zero-drift existing & unused banked clips
# totaling 720 frames (30.000s @ 24fps), downscaled to 640x360 for rough-cut
# concat -> act1_8_rough_cut.mp4 (4035f) & act1_8_with_music.mp4.
# ------------------------------------------------------------------------------

AUDIO_FILE="${1:-Club_Ka_Bwaal.mp3}"
SOURCE_720P="flowmusic_batch/flowmusic_30s_finale_720p.mp4"

if [[ ! -f "act1_7_rough_cut.mp4" ]]; then
  echo "Error: act1_7_rough_cut.mp4 not found in $(pwd)"
  exit 1
fi

if [[ ! -f "$SOURCE_720P" ]]; then
  echo "Error: $SOURCE_720P not found in $(pwd)"
  exit 1
fi

find_clip() {
  local prefix="$1"
  local found=""
  found=$(ls ${prefix}*.mp4 2>/dev/null | head -n 1 || true)
  echo "$found"
}

rm -rf trimmed_finale30
mkdir -p trimmed_finale30
> concat_finale30.txt

# Format: "cut_id|source_type|prefix_or_path|start_time|vf_filter|target_frames"
# 11 cuts totaling exact 720 frames (30.000s @ 24fps):
SEGMENTS=(
  "fin_01_spin_29|clip|shot_29|00:00:00.15|setpts=PTS/1.30|48"
  "fin_02_highfive_45|clip|shot_45|00:00:00.15|setpts=PTS/1.30|48"
  "fin_03_rooftop_a|raw|$SOURCE_720P|00:00:04.00|scale=640:360|288"
  "fin_04_zoya_void_26b|clip|shot_26b|00:00:02.00|setpts=PTS/1.0|24"
  "fin_05_chains_43|clip|shot_43|00:00:01.25|setpts=PTS/0.75|24"
  "fin_06_footwork_m1|clip|shot_c1b_m1|00:00:00.25|setpts=PTS/1.0|24"
  "fin_07_rooftop_b|raw|$SOURCE_720P|00:00:19.00|scale=640:360|24"
  "fin_08_topdown_w1|clip|shot_c1b_w1|00:00:00.25|setpts=PTS/1.0|48"
  "fin_09_crowd_whip_5|clip|shot_c1b_5|00:00:01.20|setpts=PTS/1.0|24"
  "fin_10_rooftop_c|raw|$SOURCE_720P|00:00:23.00|scale=640:360|120"
  "fin_11_underarm_36|clip|shot_36|00:00:00.15|setpts=PTS/1.30|48"
)

for entry in "${SEGMENTS[@]}"; do
  IFS="|" read -r cut_id stype src start vf_filter frames <<< "$entry"
  if [[ "$stype" == "clip" ]]; then
    input_file=$(find_clip "$src")
    if [[ -z "$input_file" ]]; then
      echo "Error: Could not find file matching ${src}*.mp4"
      exit 1
    fi
  else
    input_file="$src"
  fi

  out_file="trimmed_finale30/${cut_id}_cut.mp4"
  echo "Processing $cut_id from $input_file ($start, $vf_filter -> ${frames} frames)..."

  ffmpeg -y -hide_banner -loglevel error \
    -ss "$start" -i "$input_file" \
    -vf "$vf_filter" -r 24 -frames:v "$frames" \
    -c:v libx264 -crf 18 -preset fast -pix_fmt yuv420p -an \
    "$out_file"

  echo "file '$out_file'" >> concat_finale30.txt
done

echo "Stitching patched 30s Finale rough cut..."
ffmpeg -y -hide_banner -loglevel error \
  -f concat -safe 0 -i concat_finale30.txt \
  -c copy finale_30s_360p_rough_cut.mp4
echo "Created finale_30s_360p_rough_cut.mp4 (720 frames / 30.000s)"

printf "file 'act1_7_rough_cut.mp4'\nfile 'finale_30s_360p_rough_cut.mp4'\n" > concat_act1_8.txt
ffmpeg -y -hide_banner -loglevel error \
  -f concat -safe 0 -i concat_act1_8.txt \
  -c copy act1_8_rough_cut.mp4
echo "Created act1_8_rough_cut.mp4 (4035 frames / 168.125s)"

if [[ -f "$AUDIO_FILE" ]]; then
  ffmpeg -y -hide_banner -loglevel error \
    -i act1_8_rough_cut.mp4 -i "$AUDIO_FILE" \
    -c:v copy -c:a aac -shortest act1_8_with_music.mp4
  echo "Created act1_8_with_music.mp4"
else
  echo "Note: '$AUDIO_FILE' not found; skipped audio mux."
fi
