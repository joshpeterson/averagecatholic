#!/bin/sh
# Local dev server for averagecatholic.com
#
# Always use this instead of a bare `jekyll serve`. It layers
# _config_dev.yml on top of _config.yml so the url and image paths
# point at localhost — styles, the header image, and all links render
# correctly in local development.
#
# NOTE: do NOT run the server with JEKYLL_ENV=production — that disables
# Jekyll's localhost url override and the site renders unstyled locally.
bundle exec jekyll serve --config _config.yml,_config_dev.yml --livereload "$@"
