#!/usr/bin/env bash
set -euo pipefail

DIR="$(cd "$(dirname "$0")" && pwd)"
CLIPS_DIR="$DIR/clips_360p"
WORK_DIR="$DIR/trimmed_b1_360p"
WAV="$DIR/Pyaar Chori Chori.wav"
OUT_VIDEO="$DIR/block1_360p_with_music.mp4"

rm -rf "$WORK_DIR"
mkdir -p "$WORK_DIR"

# 102.000 BPM, 24 fps, ANCHOR=0.020s -> Block 1 (6 bars = 24 beats = 339 frames = 14.125s)
# Args: <id> <src_file> <ss_sec> <src_span_sec> <target_frames> <extra_vf>
build_seg() {
  local id="$1"
  local src="$CLIPS_DIR/$2"
  local ss="$3"
  local src_span="$4"
  local frames="$5"
  local extra_vf="${6:-}"

  # Compute exact speed ratio: target_dur / src_span
  local ratio
  ratio=$(python3 -c "print(f'{($frames/24.0)/float($src_span):.6f}')")
  local in_dur
  in_dur=$(python3 -c "print(f'{float($src_span)+0.12:.3f}')")

  local vf="setpts=${ratio}*PTS,fps=24,scale=640:360:flags=lanczos,setsar=1"
  if [[ -n "$extra_vf" ]]; then
    vf="${vf},${extra_vf}"
  fi

  ffmpeg -y -hide_banner -loglevel error \
    -ss "$ss" -t "$in_dur" -i "$src" \
    -vf "$vf" \
    -frames:v "$frames" \
    -r 24 -c:v libx264 -crf 18 -preset fast -pix_fmt yuv420p -an \
    "$WORK_DIR/${id}.mp4"
}

# b1_01: 0:00.00 - 0:02.38 (57f, 1.0x walk) + 0.3s fade-in
build_seg "b1_01" "shot_b1_01.mp4" "0.25" "2.375" 57 "fade=t=in:st=0:d=0.30"
# b1_02: 0:02.38 - 0:04.71 (56f, 1.0x rack focus + coffee steam)
build_seg "b1_02" "shot_b1_02.mp4" "0.25" "2.333" 56
# b1_03: 0:04.71 - 0:07.08 (57f, Hook F-1 "Pyaar chori chori" lip-sync aligned @0.90s->2.97s)
build_seg "b1_03" "shot_b1_03.mp4" "0.90" "2.070" 57
# b1_04: 0:07.08 - 0:09.42 (56f, Hook F-2 "...pyaar chori chori" lip-sync aligned @0.88s->2.96s)
build_seg "b1_04" "shot_b1_04.mp4" "0.88" "2.080" 56
# b1_05: 0:09.42 - 0:11.79 (57f, Hook M-1 "Pyaar chori, pyaar chori" lip-sync aligned @1.22s->2.88s)
build_seg "b1_05" "shot_b1_05.mp4" "1.22" "1.660" 57
# b1_06: 0:11.79 - 0:14.13 (56f, 1.0x wide promenade sunset drop)
build_seg "b1_06" "shot_b1_06.mp4" "0.25" "2.333" 56 "fade=t=out:st=2.00:d=0.33"

CONCAT_LIST="$DIR/concat_b1.txt"
: > "$CONCAT_LIST"
for seg in b1_01 b1_02 b1_03 b1_04 b1_05 b1_06; do
  echo "file '$WORK_DIR/${seg}.mp4'" >> "$CONCAT_LIST"
done

# Concat video segments cleanly then mux master WAV (0.000s - 14.125s, skip album-art stream)
ffmpeg -y -hide_banner -loglevel error \
  -f concat -safe 0 -i "$CONCAT_LIST" \
  -t 14.125 -i "$WAV" \
  -map 0:v:0 -map 1:a:0 \
  -c:v copy \
  -af "afade=t=out:st=13.70:d=0.425" \
  -c:a aac -b:a 192k -ar 48000 \
  -shortest \
  "$OUT_VIDEO"

echo "Built $OUT_VIDEO"
ffprobe -v error -count_frames -select_streams v:0 \
  -show_entries stream=width,height,r_frame_rate,nb_read_frames,duration \
  -of default=noprint_wrappers=1 "$OUT_VIDEO"
