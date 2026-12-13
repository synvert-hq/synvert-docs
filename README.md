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
| Build command | `sh cloudflare/build.sh` (or the `jekyll build` default) |
| Build output directory | `_site` |

`_config.yml` is the production configuration: it carries the canonical URL,
the playground URL, the Cloudflare Web Analytics token and the exclude list, so
the plain `jekyll build` default builds the same site as
`cloudflare/build.sh` (which just adds `bundle exec` and a `bundle install`
fallback). There is no separate `_config_cloudflare.yml` any more.

Build-time image compression is gone: the images in `assets/img` are already
optimized, and the plugin rewrote them on every local build.

The build image picks up Ruby from `.ruby-version` (4.0.10). If that version is
not available in the image yet, set the `RUBY_VERSION` environment variable to
`4.0.10` for both the Production and Preview environments.

Because a bare `jekyll build` does not go through bundler, it activates the gems
preinstalled in the build image and fails with
`You have already activated ..., but your Gemfile requires ...` as soon as one
of them differs from `Gemfile.lock`. That is why the stdlib gems in `Gemfile`
are pinned to the exact versions shipped with Ruby 4.0.10.

To build and deploy manually:

```sh
bundle install
sh cloudflare/build.sh
npx wrangler pages deploy --branch main
```
