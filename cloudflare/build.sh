#!/bin/sh
set -eu

cd "$(dirname "$0")/.."
bundle check >/dev/null 2>&1 || bundle install
JEKYLL_ENV=production bundle exec jekyll build --config _config.yml,_config_cloudflare.yml
