#!/bin/sh
set -eu

# Publish the exact source revision; never move a mutable latest tag.
if [ -n "$(git status --porcelain)" ]; then
    printf '%s\n' "Commit or stash local changes before publishing an image." >&2
    exit 1
fi
revision=$(git rev-parse HEAD)
image="${COMMENTO_IMAGE:-ghcr.io/urpylka/commento}"
docker buildx build --push \
    --build-arg "VERSION=$revision" \
    --tag "$image:sha-$revision" \
    --label "org.opencontainers.image.source=https://github.com/urpylka/commento" \
    --label "org.opencontainers.image.revision=$revision" \
    --platform "${COMMENTO_PLATFORMS:-linux/amd64,linux/arm64}" .
