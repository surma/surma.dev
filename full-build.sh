#!/bin/bash

set -e

BRANCH=$(echo ${BRANCH:-$(git branch --show-current)} | sed -r 's!/!-!g')
TARGET_DOMAIN="$BRANCH--surmblog.netlify.app"
if [ "$BRANCH" = "master" ]; then
  TARGET_DOMAIN="surma.dev"
fi

export TARGET_DOMAIN
export BRANCH

PUBLIC_URL=${PUBLIC_URL:-"https://${TARGET_DOMAIN}"}
npx eleventy
# Vite copies .tmp/public to the output as-is. Eleventy writes the Atom feed
# there. Add the repo's public/ (with dotfiles: .well-known for WKD).
mkdir -p .tmp/public
cp -R public/. .tmp/public/
npx vite build
