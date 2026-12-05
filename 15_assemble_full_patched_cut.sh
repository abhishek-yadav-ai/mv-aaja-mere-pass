#!/usr/bin/env bash
set -euo pipefail

# ------------------------------------------------------------------------------
# 15_assemble_full_patched_cut.sh
# Unified full-song assembly (0:00.00 - 2:54.58 | 4190 frames @ 24fps).
# Automatically prioritizes refreshed/upgraded native 720p clips in clips_720p/
# (scaling to TARGET_RES: 640:360 by default, or 1280:720 when TARGET_RES=720p)
# and falls back to verified 360p clips for any remaining un-upgraded shots.
# ------------------------------------------------------------------------------

AUDIO_FILE="${1:-Club_Ka_Bwaal.mp3}"
TARGET_RES="${TARGET_RES:-360p}"
if [[ "$TARGET_RES" == "720p" ]]; then
  SCALE_DIM="1280:720"
  OUT_PREFIX="full_mv_2m54_720p"
else
  SCALE_DIM="640:360"
  OUT_PREFIX="full_mv_2m54"
fi

SOURCE_FM="flowmusic_batch/flowmusic_30s_finale_720p.mp4"

# Resolve best clip on disk: prefers clips_720p/<id>_720p*.mp4, else root <fallback>*.mp4
resolve_clip() {
  local pref720="$1"
  local fall360="$2"
  local found=""
  found=$(ls clips_720p/${pref720}*.mp4 2>/dev/null | head -n 1 || true)
  if [[ -z "$found" && -n "$fall360" ]]; then
    found=$(ls ${fall360}*.mp4 2>/dev/null | head -n 1 || true)
  fi
  echo "$found"
}

rm -rf trimmed_full
mkdir -p trimmed_full
> concat_full.txt

# Format: "cut_id|pref720|fall360|start|vf_extra|frames"
CUTS=(
  # --- Act 1 (0:00.00 - 0:15.42 | 370f @ 125 BPM) ---
  "001_01|shot_01_720p|shot_01|00:00:00.85||46"
  "002_02|shot_02_720p|shot_02|00:00:01.00||23"
  "003_03|shot_03_720p|shot_03|00:00:00.25||46"
  "004_04|shot_04_720p|shot_04|00:00:00.85||23"
  "005_05|shot_05_720p|shot_05|00:00:00.35||46"
  "006_06|shot_06_720p|shot_06|00:00:00.40||46"
  "007_07|shot_07_720p|shot_07|00:00:00.35||23"
  "008_08|shot_08_720p|shot_08|00:00:00.35||47"
  "009_09|shot_09_720p|shot_09|00:00:00.08||70"

  # --- Act 2A / Chorus 1A (0:15.42 - 0:30.75 | 368f @ 125 BPM) ---
  "010_10a|shot_10a_720p|shot_10a|00:00:00.40||23"
  "011_10b|shot_10b_720p|shot_10b|00:00:00.25|setpts=PTS/1.25|46"
  "012_11v2|shot_11_v2_720p|shot_11|00:00:00.15|setpts=PTS/1.30|46"
  "013_12_07|shot_07_720p|shot_07|00:00:01.75||23"
  "014_13v2|shot_13_v2_720p|shot_13|00:00:00.15|setpts=PTS/1.30|46"
  "015_14_04|shot_04_720p|shot_04|00:00:01.85||23"
  "016_15v2|shot_15_v2_720p|shot_15|00:00:00.15|setpts=PTS/1.30|46"
  "017_16_10a|shot_10a_720p|shot_10a|00:00:01.85||23"
  "018_17|shot_17_720p|shot_17|00:00:00.50||46"
  "019_18v2|shot_18_v2_720p|shot_18|00:00:00.25|setpts=PTS/1.05|46"

  # --- Chorus 1A Tag (0:30.75 - 0:32.125 | 33f) ---
  "020_19a|shot_04_720p|shot_04|00:00:00.18||16"
  "021_19b|shot_08_720p|shot_08|00:00:02.27||17"

  # --- Chorus 1B (0:32.125 - 0:48.125 | 384f @ 120 BPM) ---
  "022_c1b_s1|shot_c1b_s1_v2_720p|shot_c1b_s1|00:00:00.95||48"
  "023_c1b_w1|shot_c1b_w1_720p|shot_c1b_w1|00:00:00.25||48"
  "024_c1b_m1|shot_c1b_m1_720p|shot_c1b_m1|00:00:00.25||36"
  "025_c1b_3|shot_c1b_3_720p|shot_c1b_3|00:00:00.15||48"
  "026_c1b_5|shot_c1b_5_720p|shot_c1b_5|00:00:01.00||36"
  "027_c1b_1|shot_c1b_1_v2_720p|shot_c1b_1|00:00:00.25||36"
  "028_c1b_sil|shot_c1b_sil_720p|shot_c1b_sil|00:00:01.00||36"
  "029_c1b_s2|shot_c1b_s2_v2_720p|shot_c1b_s2|00:00:00.08|setpts=PTS/0.85|48"
  "030_c1b_t1|shot_c1b_t1_720p|shot_c1b_t1|00:00:00.20|setpts=PTS/1.25|48"

  # --- Act 3 / Rap Verse 1 (0:48.125 - 1:04.125 | 384f @ 120 BPM) ---
  "031_20|shot_20_720p|shot_20|00:00:00.65|setpts=PTS/1.02|48"
  "032_21|shot_21_720p|shot_21|00:00:00.15|setpts=PTS/1.35|48"
  "033_22|shot_22_720p|shot_22|00:00:00.20|setpts=PTS/1.20|48"
  "034_23|shot_23_720p|shot_23|00:00:00.28|setpts=PTS/0.95|48"
  "035_24a|shot_c1b_3_720p|shot_c1b_3|00:00:02.00||24"
  "035_24b|shot_c1b_sil_720p|shot_c1b_sil|00:00:00.00||24"
  "036_25|shot_25_720p|shot_25|00:00:00.88||48"
  "037_26a|shot_26a_720p|shot_26a|00:00:00.50|setpts=PTS/1.20|24"
  "038_26b|shot_26b_720p|shot_26b|00:00:00.00||24"
  "039_27|shot_27_720p|shot_27|00:00:01.50|setpts=PTS/2.00|48"

  # --- Pre-Chorus 1 (1:04.125 - 1:16.125 | 288f @ 120 BPM) ---
  "040_28|shot_28_720p|shot_28|00:00:00.72|setpts=PTS/1.05|48"
  "041_29|shot_29_720p|shot_29|00:00:00.15|setpts=PTS/1.30|48"
  "042_30|shot_30_720p|shot_30|00:00:00.25||48"
  "043_32a|shot_32a_720p|shot_32a|00:00:00.30|setpts=PTS/1.20|24"
  "044_32b|shot_32b_720p|shot_32b|00:00:00.00||24"
  "045_33|shot_33_720p|shot_33|00:00:00.15|setpts=PTS/1.30|48"
  "046_31v2|shot_31_v2_720p|shot_31|00:00:00.10|setpts=PTS/1.20|48"

  # --- Chorus 2A & 2B (1:16.125 - 1:48.125 | 768f @ 120 BPM) ---
  "047_34a|shot_02_720p|shot_02|00:00:02.00||12"
  "048_34b|shot_34_v2_720p|shot_34|00:00:00.15|setpts=PTS/1.30|36"
  "049_35v2|shot_35_v2_720p|shot_35|00:00:00.88||48"
  "050_36|shot_36_720p|shot_36|00:00:00.15|setpts=PTS/1.30|48"
  "051_36b|shot_26b_720p|shot_26b|00:00:01.00||24"
  "052_36c|shot_c1b_m1_720p|shot_c1b_m1|00:00:01.75||24"
  "053_37v2|shot_37_v2_720p|shot_37|00:00:00.15|setpts=PTS/1.30|48"
  "054_38v2|shot_38_v2_720p|shot_38|00:00:00.00|setpts=PTS/0.75|48"
  "055_38b|shot_32b_720p|shot_32b|00:00:01.00||24"
  "056_38c1|shot_17_720p|shot_17|00:00:00.00||12"
  "057_38c2|shot_07_720p|shot_07|00:00:01.31||12"
  "058_39|shot_39_720p|shot_39|00:00:00.20|setpts=PTS/1.25|48"
  "059_40v2|shot_40_v2_720p|shot_40|00:00:00.38|setpts=PTS/0.70|48"
  "060_41v2|shot_41_v2_720p|shot_41|00:00:00.15|setpts=PTS/1.30|48"
  "061_42v2|shot_42_v2_720p|shot_42|00:00:00.08|setpts=PTS/0.85|48"
  "062_43a|shot_43_720p|shot_43|00:00:00.25||24"
  "063_43b|shot_02_720p|shot_02|00:00:00.00||24"
  "064_44v2|shot_44_v2_720p|shot_44|00:00:00.15|setpts=PTS/1.30|48"
  "065_45|shot_45_720p|shot_45|00:00:00.15|setpts=PTS/1.30|48"
  "066_46a|shot_c1b_1_v2_720p|shot_c1b_1|00:00:01.75||24"
  "066_46b|shot_34_v2_720p|shot_34|00:00:02.00||24"
  "067_47|shot_47_720p|shot_47|00:00:00.20|setpts=PTS/1.25|48"

  # --- Rap Verse 2 (1:48.125 - 2:02.125 | 336f @ 120 BPM) ---
  "068_48|shot_48_720p|shot_48|00:00:00.78|setpts=PTS/1.02|48"
  "069_49|shot_49_720p|shot_49|00:00:00.15|setpts=PTS/1.25|48"
  "070_50|shot_50_720p|shot_50|00:00:00.06|setpts=PTS/1.18|48"
  "071_51|shot_51_720p|shot_51|00:00:00.15|setpts=PTS/1.14|48"
  "072_52|shot_52_720p|shot_52|00:00:00.43|setpts=PTS/1.20|48"
  "073_53a|shot_43_720p|shot_43|00:00:02.00||24"
  "074_53b|shot_32b_720p|shot_32b|00:00:02.00||24"
  "075_54|shot_54_720p|shot_54|00:00:00.78||48"

  # --- Bridge & Title Drop (2:02.125 - 2:18.125 | 384f @ 120 BPM) ---
  "076_55|shot_55_720p|shot_55|00:00:00.62|setpts=PTS/1.05|48"
  "077_56|shot_56_720p|shot_56|00:00:00.15|setpts=PTS/1.35|48"
  "078_57|shot_57_720p|shot_57|00:00:00.83||48"
  "079_58|shot_58_720p|shot_58|00:00:00.25|setpts=PTS/1.05|48"
  "080_59a|shot_26a_720p|shot_26a|00:00:01.50||24"
  "080_59b|shot_32a_720p|shot_32a|00:00:01.30||24"
  "081_60|shot_60_720p|shot_60|00:00:00.15|setpts=PTS/1.35|48"
  "082_61|shot_61_720p|shot_61|00:00:00.55|setpts=PTS/1.15|48"
  "083_62|shot_62_720p|shot_62|00:00:00.15|setpts=PTS/1.35|48"

  # --- Final Chorus 3 + Dance Break + Outro Hook (2:18.125 - 2:48.125 | 720f @ 120 BPM) ---
  "084_fin01|shot_29_720p|shot_29|00:00:00.15|setpts=PTS/1.30|48"
  "085_fin02|shot_45_720p|shot_45|00:00:00.15|setpts=PTS/1.30|48"
  "086_fin03|__FLOWMUSIC__|__FLOWMUSIC__|00:00:04.05||288"
  "087_fin04|shot_26b_720p|shot_26b|00:00:02.00||24"
  "088_fin05|shot_43_720p|shot_43|00:00:01.25|setpts=PTS/0.75|24"
  "089_fin06|shot_42_v2_720p|shot_42|00:00:01.78||24"
  "090_fin07|shot_c1b_5_720p|shot_c1b_5|00:00:01.20||24"
  "091_fin08|shot_c1b_w1_720p|shot_c1b_w1|00:00:01.50|setpts=PTS/0.75|48"
  "092_fin09a|shot_38_v2_720p|shot_38|00:00:01.80||24"
  "092_fin09b|__FLOWMUSIC__|__FLOWMUSIC__|00:00:23.04|tpad=stop_mode=clone:stop_duration=0.10|168"

  # --- Outro Cold Tag (2:48.125 - 2:54.58 | 155f) ---
  "095_63|shot_63_720p|shot_63|00:00:01.20|setpts=PTS/0.90|48"
  "096_64|shot_64_720p|shot_64|00:00:00.72|tpad=stop_mode=clone:stop_duration=2.30,fade=t=out:st=3.00:d=1.45|107"
)

count_720=0
count_360=0

for entry in "${CUTS[@]}"; do
  IFS="|" read -r cut_id p720 f360 start vf_extra frames <<< "$entry"
  if [[ "$p720" == "__FLOWMUSIC__" ]]; then
    input_file="$SOURCE_FM"
    ((count_720+=1))
  else
    input_file=$(resolve_clip "$p720" "$f360")
    if [[ -z "$input_file" ]]; then
      echo "Error: Could not find clip for $cut_id ($p720 / $f360)"
      exit 1
    fi
    if [[ "$input_file" == clips_720p/* ]]; then
      ((count_720+=1))
    else
      ((count_360+=1))
    fi
  fi

  vf_chain="scale=${SCALE_DIM}:flags=lanczos"
  if [[ -n "$vf_extra" ]]; then
    vf_chain="${vf_extra},${vf_chain}"
  fi

  out_file="trimmed_full/${cut_id}_cut.mp4"
  echo "[$cut_id] $input_file ($start, $vf_chain -> ${frames}f)..."
  ffmpeg -y -hide_banner -loglevel error \
    -ss "$start" -i "$input_file" \
    -vf "$vf_chain" -r 24 -frames:v "$frames" \
    -c:v libx264 -crf 18 -preset fast -pix_fmt yuv420p -an \
    "$out_file"

  echo "file '$out_file'" >> concat_full.txt
done

echo "Stitching full 2:54.58 cut (${OUT_PREFIX}_rough_cut.mp4, ${count_720} 720p-sourced cuts + ${count_360} 360p-sourced cuts)..."
ffmpeg -y -hide_banner -loglevel error \
  -f concat -safe 0 -i concat_full.txt \
  -c copy "${OUT_PREFIX}_rough_cut.mp4"

if [[ -f "$AUDIO_FILE" ]]; then
  ffmpeg -y -hide_banner -loglevel error \
    -i "${OUT_PREFIX}_rough_cut.mp4" -i "$AUDIO_FILE" \
    -c:v copy -c:a aac -shortest "${OUT_PREFIX}_with_music.mp4"
  echo "Created ${OUT_PREFIX}_with_music.mp4"
fi
