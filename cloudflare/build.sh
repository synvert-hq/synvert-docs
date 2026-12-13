#!/bin/sh
set -eu

cd "$(dirname "$0")/.."

# Cloudflare Pages installs the bundle before running the build command, but
# keep this usable by hand on a fresh checkout.
bundle check >/dev/null 2>&1 || bundle install

# `bundle exec` keeps the build independent of the gem versions preinstalled in
# the build image. _config.yml already holds the production settings, so no
# extra --config is needed.
JEKYLL_ENV=production bundle exec jekyll build
