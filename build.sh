#!/usr/bin/env bash
# Cloudflare Pages runs this as its build command (`bash build.sh`).
# SITE_URL is set in Cloudflare, with one value for Production and another for Preview.
set -euo pipefail

if [[ -z "${SITE_URL:-}" ]]; then
  echo "build.sh: SITE_URL is empty. Set it to the site's full address, e.g. https://example.org/" >&2
  exit 1
fi

hugo version

# Cloudflare keeps only .cache between builds, so Hugo's caches go there.
hugo build --gc --minify --baseURL "${SITE_URL%/}/" --cacheDir "$PWD/.cache"
