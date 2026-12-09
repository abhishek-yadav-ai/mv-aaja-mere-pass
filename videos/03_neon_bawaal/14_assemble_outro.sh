#!/usr/bin/env bash
set -euo pipefail

# ------------------------------------------------------------------------------
# 14_assemble_outro.sh
# Frame-accurate assembly for Outro Cold Tag (2:48.125 - 2:54.58 | 155 frames
# @ 24fps): shot_63_720p ("Hum dono.", 48f) + shot_64_720p ("Huh?" + smooth
# fade-to-black tail across silence, 107f), stitched onto act1_8_rough_cut.mp4
# (4035f) -> act1_9_rough_cut.mp4 (4190f / 174.583s) and muxed with
# Club_Ka_Bwaal.mp3 -> act1_9_with_music.mp4.
# ------------------------------------------------------------------------------

AUDIO_FILE="${1:-Club_Ka_Bwaal.mp3}"

if [[ ! -f "act1_8_rough_cut.mp4" ]]; then
  echo "Error: act1_8_rough_cut.mp4 not found in $(pwd)"
  exit 1
fi

s63=$(ls clips_720p/shot_63_720p*.mp4 2>/dev/null | head -n 1 || true)
s64=$(ls clips_720p/shot_64_720p*.mp4 2>/dev/null | head -n 1 || true)
if [[ -z "$s63" || -z "$s64" ]]; then
  echo "Error: Missing shot_63_720p or shot_64_720p in clips_720p/"
  exit 1
fi

rm -rf trimmed_outro
mkdir -p trimmed_outro
> concat_outro.txt

echo "Processing outro_01_63_hum_dono from $s63 (00:00:01.20, setpts=PTS/0.90 -> 48f)..."
ffmpeg -y -hide_banner -loglevel error \
  -ss 00:00:01.20 -i "$s63" \
  -vf "setpts=PTS/0.90,scale=640:360" -r 24 -frames:v 48 \
  -c:v libx264 -crf 18 -preset fast -pix_fmt yuv420p -an \
  trimmed_outro/outro_01_63_cut.mp4
echo "file 'trimmed_outro/outro_01_63_cut.mp4'" >> concat_outro.txt

echo "Processing outro_02_64_huh_fade from $s64 (00:00:01.00 + hold + fade -> 107f)..."
ffmpeg -y -hide_banner -loglevel error \
  -ss 00:00:01.00 -i "$s64" \
  -vf "scale=640:360,tpad=stop_mode=clone:stop_duration=2.60,fade=t=out:st=3.00:d=1.45" -r 24 -frames:v 107 \
  -c:v libx264 -crf 18 -preset fast -pix_fmt yuv420p -an \
  trimmed_outro/outro_02_64_cut.mp4
echo "file 'trimmed_outro/outro_02_64_cut.mp4'" >> concat_outro.txt

ffmpeg -y -hide_banner -loglevel error \
  -f concat -safe 0 -i concat_outro.txt \
  -c copy outro_rough_cut.mp4
echo "Created outro_rough_cut.mp4 (155 frames / 6.458s)"

printf "file 'act1_8_rough_cut.mp4'\nfile 'outro_rough_cut.mp4'\n" > concat_act1_9.txt
ffmpeg -y -hide_banner -loglevel error \
  -f concat -safe 0 -i concat_act1_9.txt \
  -c copy act1_9_rough_cut.mp4
echo "Created act1_9_rough_cut.mp4 (4190 frames / 174.583s)"

if [[ -f "$AUDIO_FILE" ]]; then
  ffmpeg -y -hide_banner -loglevel error \
    -i act1_9_rough_cut.mp4 -i "$AUDIO_FILE" \
    -c:v copy -c:a aac -shortest act1_9_with_music.mp4
  echo "Created act1_9_with_music.mp4"
fi
