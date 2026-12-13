#!/bin/sh
set -eu

cd "$(dirname "$0")/.."

# Cloudflare Pages may or may not have installed the bundle already.
bundle check >/dev/null 2>&1 || bundle install

# `bundle exec` is required. A bare `jekyll build` activates whatever versions
# the build image has installed and dies with "You have already activated ...,
# but your Gemfile requires ..." when they differ from Gemfile.lock.
JEKYLL_ENV=production bundle exec jekyll build --config _config.yml,_config_cloudflare.yml
