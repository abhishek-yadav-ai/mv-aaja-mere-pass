#!/usr/bin/env bash
set -euo pipefail

# Stage irreplaceable media keepers & project files for a video into a clean
# gitignored folder ready for manual drag-and-drop upload to Google Drive.
#
# Usage:
#   ./scripts/stage_backup.sh <video_dir> [staging_root]

if [[ $# -lt 1 ]]; then
  echo "Usage: $0 <video_dir> [staging_root]" >&2
  exit 1
fi

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
RAW_DIR="${1%/}"
if [[ "$RAW_DIR" = /* ]]; then
  VIDEO_DIR="$RAW_DIR"
else
  VIDEO_DIR="$REPO_ROOT/$RAW_DIR"
fi

if [[ ! -d "$VIDEO_DIR" ]]; then
  echo "Error: Directory not found: $VIDEO_DIR" >&2
  exit 1
fi

STAGING_ROOT="${2:-$REPO_ROOT/_backup_staging}"
VIDEO_SLUG="$(basename "$VIDEO_DIR")"
DEST="$STAGING_ROOT/$VIDEO_SLUG"

rm -rf "$DEST"
mkdir -p "$DEST"

rsync -a \
  --exclude='.DS_Store' \
  --exclude='_archive*/' \
  --exclude='trimmed/' \
  --exclude='trimmed_*/' \
  --exclude='concat_*.txt' \
  --exclude='*_rough_cut.mp4' \
  --exclude='*_with_music.mp4' \
  --exclude='preview_*.mp4' \
  --exclude='shorts_tmp/' \
  --exclude='.tmp/' \
  "$VIDEO_DIR/" "$DEST/"

echo "=== Staged Backup Ready ==="
echo "Folder: $DEST"
echo "Total size: $(du -sh "$DEST" | cut -f1)"
echo ""
echo "Contents:"
du -sh "$DEST"/*
echo ""
echo "Next steps:"
echo "  1. Open staging folder in Finder: open \"$STAGING_ROOT\""
echo "  2. Upload \"$VIDEO_SLUG\" into Google Drive / a3y-music-videos / videos /"
echo "  3. After upload completes, delete the staging copy:"
echo "     rm -rf \"$DEST\""
