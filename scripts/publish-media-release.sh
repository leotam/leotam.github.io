#!/usr/bin/env bash
# Copy podcast MP3s into the media repo (leotam/podcast-media) and push it.
# GitHub Pages serves them with Content-Type: audio/mpeg, which Apple Podcasts
# and Spotify require; GitHub Releases serve application/octet-stream and are
# rejected by both.
set -euo pipefail

MEDIA_GITHUB_REPO="${MEDIA_GITHUB_REPO:-leotam/podcast-media}"
MEDIA_REPO="${MEDIA_REPO:-$(cd "$(dirname "$0")/../../leotam-podcast-media" && pwd)}"
AUDIO_DIR="${AUDIO_DIR:-/Volumes/MacPNY_c3030/marketing-studio/substack/migrated-audio}"

echo "Checking GitHub push access on ${MEDIA_GITHUB_REPO}..."
CAN_PUSH="$(gh api "repos/${MEDIA_GITHUB_REPO}" --jq '.permissions.push')"
if [[ "${CAN_PUSH}" != "true" ]]; then
  echo "ERROR: Current gh account lacks push permission on ${MEDIA_GITHUB_REPO}."
  echo "Run: gh auth login   (or: gh auth switch --user leotam)"
  exit 1
fi

if [[ ! -d "${AUDIO_DIR}" ]]; then
  echo "ERROR: Audio directory not found: ${AUDIO_DIR}"
  exit 1
fi
if [[ ! -d "${MEDIA_REPO}/.git" ]]; then
  echo "ERROR: Media repo checkout not found: ${MEDIA_REPO}"
  echo "Clone it first: git clone https://github.com/${MEDIA_GITHUB_REPO}.git ${MEDIA_REPO}"
  exit 1
fi

MP3_COUNT="$(find "${AUDIO_DIR}" -maxdepth 1 -name '*.mp3' | wc -l | tr -d ' ')"
echo "Copying ${MP3_COUNT} MP3 files into ${MEDIA_REPO}/episodes ..."
mkdir -p "${MEDIA_REPO}/episodes"
cp "${AUDIO_DIR}"/*.mp3 "${MEDIA_REPO}/episodes/"

git -C "${MEDIA_REPO}" add episodes
if ! git -C "${MEDIA_REPO}" diff --cached --quiet; then
  git -C "${MEDIA_REPO}" commit -m "Add podcast audio (${MP3_COUNT} episodes)"
fi
git -C "${MEDIA_REPO}" push origin master

echo "Done. Check a file: curl -sI https://leotam.github.io/podcast-media/episodes/<file>.mp3 | grep -i content-type"
