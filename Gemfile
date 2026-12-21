source "https://rubygems.org"

# Keep Jekyll at the same major version the GitHub Actions workflow builds
# with, so local `jekyll serve` matches production output.
gem "jekyll", "~> 4.3.4"

group :jekyll_plugins do
  # Downloads the Feeling Responsive theme from Phlow/feeling-responsive at
  # build time (see `remote_theme` in _config.yml).
  gem "jekyll-remote-theme"

  # Blog pagination — needed by the theme once a blog section is added.
  gem "jekyll-paginate"

  # Generates the /feed.xml RSS feed referenced in _data/services.yml.
  gem "jekyll-feed"
end

# Performance-booster for watching directories on Windows
gem "wdm", "~> 0.1.1", :platforms => [:mingw, :x64_mingw, :mswin]
