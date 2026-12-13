# Synvert

### Install dependencies

```
bundle install
```

### Start server

```
bundle exec jekyll serve --watch
```

### Visit

open `http://localhost:4000/` on browser

### Cloudflare Pages

Deployment is handled by Cloudflare Pages' Git integration: every push to `main`
builds and deploys, and pull requests get preview deployments. There is no
GitHub Actions workflow.

Project settings in the Cloudflare dashboard:

| Setting | Value |
| --- | --- |
| Production branch | `main` |
| Build command | `sh cloudflare/build.sh` |
| Build output directory | `_site` |

`cloudflare/build.sh` builds with `_config.yml` + `_config_cloudflare.yml`
(production URLs, Cloudflare Web Analytics, checked-in images instead of
build-time image compression).

The build command must be `sh cloudflare/build.sh`, not the `jekyll build`
default: the default skips `bundle exec` — which fails with
`You have already activated ..., but your Gemfile requires ...` whenever the
build image ships different gem versions than `Gemfile.lock` — and it also
ignores `_config_cloudflare.yml`.

The build image picks up Ruby from `.ruby-version` (4.0.10). If that version is
not available in the image yet, set the `RUBY_VERSION` environment variable to
`4.0.10` for both the Production and Preview environments.

To build and deploy manually:

```sh
bundle install
sh cloudflare/build.sh
npx wrangler pages deploy --branch main
```
