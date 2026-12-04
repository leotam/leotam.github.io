#!/usr/bin/env bash
set -euo pipefail

REPO="${BLOG_GITHUB_REPO:-leotam/leotam.github.io}"
TAG="${MEDIA_RELEASE_TAG:-media-v1}"
AUDIO_DIR="${AUDIO_DIR:-/Volumes/MacPNY_c3030/marketing-studio/substack/migrated-audio}"
BLOG_DIR="$(cd "$(dirname "$0")/.." && pwd)"

echo "Checking GitHub push access on ${REPO}..."
CAN_PUSH="$(gh api "repos/${REPO}" --jq '.permissions.push')"
if [[ "${CAN_PUSH}" != "true" ]]; then
  echo "ERROR: Current gh account lacks push permission on ${REPO}."
  echo "Run: gh auth login   (or gh auth switch --user leotam)"
  exit 1
fi

if [[ ! -d "${AUDIO_DIR}" ]]; then
  echo "ERROR: Audio directory not found: ${AUDIO_DIR}"
  exit 1
fi

MP3_COUNT="$(find "${AUDIO_DIR}" -maxdepth 1 -name '*.mp3' | wc -l | tr -d ' ')"
echo "Found ${MP3_COUNT} MP3 files in ${AUDIO_DIR}"

if ! gh release view "${TAG}" --repo "${REPO}" >/dev/null 2>&1; then
  echo "Creating GitHub Release ${TAG} on ${REPO}..."
  gh release create "${TAG}" \
    --repo "${REPO}" \
    --title "Podcast Audio Media (${TAG})" \
    --notes "Self-hosted NotebookLM Audio Overview MP3s migrated from amicusai.substack.com for leotam.github.io."
fi

echo "Uploading ${MP3_COUNT} MP3 assets to release ${TAG}..."
gh release upload "${TAG}" "${AUDIO_DIR}"/*.mp3 --repo "${REPO}" --clobber

echo "Pushing ${BLOG_DIR} to origin..."
git -C "${BLOG_DIR}" push origin master

echo "Done! Verify https://leotam.github.io, https://leotam.github.io/podcast/, and https://leotam.github.io/sitemap.xml"
