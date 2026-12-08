source "https://rubygems.org"

# Liquid 4.0.3 (pinned by github-pages) calls String#tainted?, removed in Ruby 3.2.
require_relative "_plugins/ruby4_compat"

gem "github-pages", group: :jekyll_plugins
gem "webrick", "~> 1.8"
# Ruby 4 no longer ships these with the default gems. Jekyll 3.9 and Liquid still require them.
gem "csv"
gem "bigdecimal"
gem "base64"
gem "logger"
