#!/usr/bin/env bash
# Shared 9:16 captioned Shorts builder for a3Y Music Videos.
# Usage from a per-video script:
#   source "$SCRIPT_DIR/../../scripts/build_shorts.sh"
#   shorts_init "<src_720p_mp4>" "<out_dir>" [fps=24]
#   build_short "<name>" <start_frame> <total_frames> "<cuts_spec>" "<overlays_spec>"

SCRIPTS_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

shorts_init() {
  local src="$1"
  local out_dir="$2"
  local fps="${3:-24}"

  if [[ ! -f "$src" ]]; then
    echo "Error: Source video not found: $src" >&2
    exit 1
  fi

  SHORTS_SRC="$src"
  SHORTS_OUT_DIR="$out_dir"
  SHORTS_FPS="$fps"
  SHORTS_TMP_DIR="$(mktemp -d "${TMPDIR:-/tmp}/a3y_shorts.XXXXXX")"
  trap 'rm -rf "$SHORTS_TMP_DIR"' EXIT

  mkdir -p "$SHORTS_OUT_DIR"
  SHORTS_RENDER_BIN="$SHORTS_TMP_DIR/render_caption"
  swiftc -O "$SCRIPTS_DIR/render_caption.swift" -o "$SHORTS_RENDER_BIN"
}

build_short() {
  local name="$1"
  local start_f="$2"
  local total_f="$3"
  local cuts_spec="$4"
  local overlays_spec="$5"

  local concat_list="$SHORTS_TMP_DIR/${name}_concat.txt"
  > "$concat_list"

  local cur_f="$start_f"
  local idx=0
  IFS=';' read -ra CUTS <<< "$cuts_spec"
  for item in "${CUTS[@]}"; do
    IFS=':' read -r dur_f crop_x <<< "$item"
    local t_start
    t_start=$(python3 -c "print(f'{${cur_f}/${SHORTS_FPS}.0:.6f}')")
    local seg_out="$SHORTS_TMP_DIR/${name}_${idx}.mp4"
    ffmpeg -y -hide_banner -loglevel error \
      -ss "$t_start" -i "$SHORTS_SRC" \
      -frames:v "$dur_f" \
      -vf "crop=405:720:${crop_x}:0,scale=720:1280:flags=lanczos" \
      -r "$SHORTS_FPS" -c:v libx264 -crf 17 -preset fast -pix_fmt yuv420p -an \
      "$seg_out"
    echo "file '$seg_out'" >> "$concat_list"
    cur_f=$((cur_f + dur_f))
    idx=$((idx + 1))
  done

  local raw_vid="$SHORTS_TMP_DIR/${name}_raw.mp4"
  ffmpeg -y -hide_banner -loglevel error -f concat -safe 0 -i "$concat_list" -c copy "$raw_vid"

  local a_start dur_s fade_out_st
  a_start=$(python3 -c "print(f'{${start_f}/${SHORTS_FPS}.0:.6f}')")
  dur_s=$(python3 -c "print(f'{${total_f}/${SHORTS_FPS}.0:.6f}')")
  fade_out_st=$(python3 -c "print(f'{${total_f}/${SHORTS_FPS}.0 - 0.12:.6f}')")

  local cap_vid="$raw_vid"
  if [[ -n "$overlays_spec" ]]; then
    local ff_inputs=(-i "$raw_vid")
    local filter_complex=""
    local prev_label="[0:v]"
    local o_idx=1
    IFS=';' read -ra OVERLAYS <<< "$overlays_spec"
    for ov in "${OVERLAYS[@]}"; do
      IFS='|' read -r t_s t_e top_hook lyr1 lyr2 cta hex <<< "$ov"
      local png_path="$SHORTS_TMP_DIR/${name}_ov_${o_idx}.png"
      "$SHORTS_RENDER_BIN" "$png_path" "$top_hook" "$lyr1" "$lyr2" "$cta" "$hex"
      ff_inputs+=(-loop 1 -t "$dur_s" -i "$png_path")
      local next_label="[v${o_idx}]"
      filter_complex+="${prev_label}[${o_idx}:v]overlay=0:0:enable='between(t,${t_s},${t_e})'${next_label};"
      prev_label="$next_label"
      o_idx=$((o_idx + 1))
    done
    filter_complex="${filter_complex%;}"
    cap_vid="$SHORTS_TMP_DIR/${name}_captioned.mp4"
    ffmpeg -y -hide_banner -loglevel error \
      "${ff_inputs[@]}" \
      -filter_complex "$filter_complex" \
      -map "$prev_label" \
      -r "$SHORTS_FPS" -c:v libx264 -crf 17 -preset fast -pix_fmt yuv420p -an \
      "$cap_vid"
  fi

  local final_out="$SHORTS_OUT_DIR/${name}.mp4"
  ffmpeg -y -hide_banner -loglevel error \
    -i "$cap_vid" \
    -ss "$a_start" -t "$dur_s" -i "$SHORTS_SRC" \
    -map 0:v:0 -map 1:a:0 \
    -c:v copy \
    -af "afade=t=in:st=0:d=0.04,afade=t=out:st=${fade_out_st}:d=0.12" \
    -c:a aac -b:a 256k -movflags +faststart -shortest \
    "$final_out"
  echo "Built $final_out"
}
