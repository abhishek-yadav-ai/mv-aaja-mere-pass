#!/usr/bin/env bash
set -euo pipefail

SRC="/Users/ayadav/dev/mv-aaja-mere-pass/Neon_Bawaal_Official_AI_Music_Video_720p.mp4"
OUT_DIR="/Users/ayadav/dev/mv-aaja-mere-pass/shorts"
TMP_DIR="/Users/ayadav/dev/mv-aaja-mere-pass/shorts_tmp"

rm -rf "$TMP_DIR"
mkdir -p "$OUT_DIR" "$TMP_DIR"

build_short() {
  local name="$1"
  local start_f="$2"
  local total_f="$3"
  local cuts_spec="$4"

  local concat_list="$TMP_DIR/${name}_concat.txt"
  > "$concat_list"

  local cur_f="$start_f"
  local idx=0
  IFS=';' read -ra CUTS <<< "$cuts_spec"
  for item in "${CUTS[@]}"; do
    IFS=':' read -r dur_f crop_x <<< "$item"
    local t_start
    t_start=$(python3 -c "print(f'{${cur_f}/24.0:.6f}')")
    local seg_out="$TMP_DIR/${name}_${idx}.mp4"
    ffmpeg -y -hide_banner -loglevel error \
      -ss "$t_start" -i "$SRC" \
      -frames:v "$dur_f" \
      -vf "crop=405:720:${crop_x}:0,scale=720:1280:flags=lanczos" \
      -r 24 -c:v libx264 -crf 17 -preset fast -pix_fmt yuv420p -an \
      "$seg_out"
    echo "file '$seg_out'" >> "$concat_list"
    cur_f=$((cur_f + dur_f))
    idx=$((idx + 1))
  done

  local raw_vid="$TMP_DIR/${name}_raw.mp4"
  ffmpeg -y -hide_banner -loglevel error -f concat -safe 0 -i "$concat_list" -c copy "$raw_vid"

  local a_start
  a_start=$(python3 -c "print(f'{${start_f}/24.0:.6f}')")
  local dur_s
  dur_s=$(python3 -c "print(f'{${total_f}/24.0:.6f}')")
  local fade_out_st
  fade_out_st=$(python3 -c "print(f'{${total_f}/24.0 - 0.12:.6f}')")

  local final_out="$OUT_DIR/${name}.mp4"
  ffmpeg -y -hide_banner -loglevel error \
    -i "$raw_vid" \
    -ss "$a_start" -t "$dur_s" -i "$SRC" \
    -map 0:v:0 -map 1:a:0 \
    -c:v copy \
    -af "afade=t=in:st=0:d=0.04,afade=t=out:st=${fade_out_st}:d=0.12" \
    -c:a aac -b:a 256k -movflags +faststart -shortest \
    "$final_out"
  echo "Built $final_out"
}

# Short 1: Chorus 1B — Aaja Mere Paas (0:32.125 - 0:48.125 | 384f / 16.00s)
build_short "Short1_Aaja_Mere_Paas_Neon_Bawaal_9x16" 771 384 \
  "48:670;48:437;36:500;48:437;36:437;36:615;36:360;48:437;48:437"

# Short 2: Bridge & Title Drop — Is Club Mein Hamara Hi Bawaal Hai (2:02.125 - 2:18.125 | 384f / 16.00s)
build_short "Short2_Is_Club_Mein_Bawaal_9x16" 2931 384 \
  "48:240;48:490;48:510;48:437;24:437;24:437;48:437;48:510;48:437"

rm -rf "$TMP_DIR"
ls -lh "$OUT_DIR"
