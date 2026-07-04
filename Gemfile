source "https://rubygems.org"

ruby "4.0.5"

gem "rails", "~> 8.0"
gem "pg", "~> 1.1"
gem "puma", ">= 5.0"
gem "bootsnap", require: false
gem "tzinfo-data", platforms: %i[ windows jruby ]

# Authentication & API
gem "bcrypt", "~> 3.1.7"
gem "jwt", "~> 2.7"
gem "rack-cors"
gem "active_model_serializers", "~> 0.10.0"

# Pagination & search
gem "kaminari"
gem "ransack"

# Slugs
gem "friendly_id", "~> 5.5"

# Authorization
gem "pundit", "~> 2.3"

# GraphQL API for mobile apps
gem "graphql", "~> 2.3"

group :development, :test do
  gem "debug", platforms: %i[ mri windows ], require: "debug/prelude"
  gem "rspec-rails", "~> 7.0"
  gem "factory_bot_rails"
  gem "faker"
  gem "shoulda-matchers", "~> 6.0"
  gem "database_cleaner-active_record"
end

group :development do
  gem "annotate"
end
