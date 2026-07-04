# Discount Pao — Rails Backend

Rails 8 API, admin panel, and affiliate engine for the Discount Pao cashback platform.

## Requirements

- Ruby 4.0.5
- PostgreSQL 14+
- Bundler 2.x

## Setup

```bash
bundle install
rails db:create db:migrate db:seed
rails server -p 3000
```

Admin panel: http://localhost:3000/admin/login

## Tests

```bash
bundle exec rspec   # 157 examples
```

## Key directories

```
app/
├── controllers/
│   ├── api/v1/          # JWT JSON API
│   ├── admin/           # Bootstrap admin panel
│   └── out_controller   # Affiliate redirect /out/:code
├── policies/            # Pundit RBAC
├── services/
│   └── affiliate/       # UrlBuilder, PostbackProcessor, RedirectService
└── models/
    ├── affiliate_network.rb
    └── affiliate_conversion.rb
```

## Rake tasks

```bash
rails seo:export    # Export SEO JSON for frontend prerender
rails db:seed       # Categories, stores, offers, demo users
```

## Affiliate networks

Seeded networks: Flipkart, Amazon, Myntra, Generic.

Update real credentials in **Admin → Affiliate Networks** before production.

Postback URL format:
```
POST /api/v1/affiliate/postback/:network_slug
```

## Environment

```bash
SITE_URL=https://www.discountpao.com
```

See parent [README](../README.md) for full documentation.
