#!/bin/bash
#
# Download the latest ffmpeg snapshot build from evermeet.cx
# The site recommends snapshot builds over release builds.

set -e

if test ! "$(uname)" = "Darwin"; then
  echo "This script is only for macOS."
  exit 1
fi

# The /ffmpeg/get/zip API was removed (HTTP 410), so scrape the snapshot
# filename (ffmpeg-<rev>-g<hash>.zip) from the download page instead.
BASE_URL="https://evermeet.cx/ffmpeg"
SNAPSHOT=$(curl -fsSL "$BASE_URL/" | grep -oE 'ffmpeg-[0-9]+-g[0-9a-f]+\.zip' | head -1)
if test -z "$SNAPSHOT"; then
  echo "› failed to find ffmpeg snapshot on $BASE_URL"
  exit 1
fi

echo "› downloading $SNAPSHOT"
curl -fL -o /tmp/ffmpeg-snapshot.zip "$BASE_URL/$SNAPSHOT"

echo "› extracting ffmpeg"
unzip -o /tmp/ffmpeg-snapshot.zip -d "$DOTFILES/bin"

chmod +x "$DOTFILES/bin/ffmpeg"
rm -f /tmp/ffmpeg-snapshot.zip

echo "› ffmpeg installed to $DOTFILES/bin/ffmpeg"
ffmpeg -version | head -1
