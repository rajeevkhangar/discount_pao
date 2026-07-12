# frozen_string_literal: true

namespace :seo do
  desc "Export store and category SEO data for frontend prerender"
  task export: :environment do
    output_path = Rails.root.join("../discount_pao_fte/prerender-data.json")

    data = {
      site_url: ENV.fetch("SITE_URL", "https://www.discountpao.com"),
      pages: [
        { path: "/", title: "Discount Pao — India's Best Cashback & Coupon Site",
          description: "Earn real cashback on Flipkart, Amazon, Myntra & 1500+ brands." },
        { path: "/stores", title: "All Cashback Stores | Discount Pao",
          description: "Browse 1500+ cashback stores in India." },
        { path: "/deals", title: "Today's Deals & Coupon Codes | Discount Pao",
          description: "Latest coupon codes and highest cashback deals." },
        { path: "/products", title: "Product Price Comparison & Cashback | Discount Pao",
          description: "Compare product prices across top retailers and earn cashback." },
        { path: "/categories", title: "All Categories | Discount Pao",
          description: "Browse cashback stores and product deals by category." },
        { path: "/register", title: "Sign Up & Get ₹30 Bonus | Discount Pao",
          description: "Create a free account and start earning cashback." }
      ],
      stores: Store.active.ordered.map { |s|
        {
          path: "/stores/#{s.slug}",
          title: "#{s.name} Cashback Upto #{s.cashback_rate}% — Discount Pao",
          description: s.description.presence || "Earn cashback on #{s.name} via Discount Pao.",
          keywords: "#{s.name.downcase} cashback, #{s.name.downcase} coupons, cashback india"
        }
      },
      categories: Category.active.ordered.map { |c|
        {
          path: "/categories/#{c.slug}",
          title: "#{c.name} Cashback Stores | Discount Pao",
          description: c.description.presence || "Shop #{c.name} and earn cashback."
        }
      },
      products: Product.active.ordered.map { |p|
        {
          path: "/products/#{p.slug}",
          title: "#{p.name} — Best Price & Cashback | Discount Pao",
          description: p.description.presence || "Compare prices for #{p.name} across top retailers and earn cashback.",
          keywords: "#{p.brand&.downcase} #{p.product_type&.downcase}, #{p.name.downcase}, product cashback india"
        }
      }
    }

    File.write(output_path, JSON.pretty_generate(data))
    puts "Exported SEO data for #{data[:stores].size} stores, #{data[:categories].size} categories, #{data[:products].size} products → #{output_path}"
  end
end
