# frozen_string_literal: true

# CashKaro-style seed data for Discount Pao
# Run: rails db:seed

AFFILIATE_TEMPLATE = "https://{domain}?utm_source=discountpao&uid={user_id}&cid={click_id}".freeze

STORE_CATALOG = {
  "Fashion" => [
    { name: "Myntra", rate: 6.5, domain: "myntra.com", featured: true,
      desc: "India's leading fashion destination", coupons: ["MYNTRA300", "STYLE20"] },
    { name: "Ajio", rate: 6.0, domain: "ajio.com", featured: true,
      desc: "Reliance fashion & lifestyle store", coupons: ["AJIOFLAT", "FASHION15"] },
    { name: "Nykaa Fashion", rate: 5.5, domain: "nykaafashion.com",
      desc: "Premium fashion & beauty", coupons: ["NYKFASH"] },
    { name: "Tata CLiQ", rate: 4.0, domain: "tatacliq.com",
      desc: "Tata's online department store", coupons: ["TATA10"] },
    { name: "Snitch", rate: 8.0, domain: "snitch.co.in",
      desc: "Men's fashion brand", coupons: ["SNITCH50"] },
    { name: "Adidas", rate: 7.0, domain: "adidas.co.in", featured: true,
      desc: "Sports & lifestyle footwear", coupons: ["ADIDAS20"] }
  ],
  "Electronics" => [
    { name: "Amazon", rate: 5.0, domain: "amazon.in", featured: true,
      desc: "Everything from A to Z", coupons: ["AMZDEAL", "PRIME50"] },
    { name: "Flipkart", rate: 5.0, domain: "flipkart.com", featured: true,
      desc: "India's biggest online store", coupons: ["FLIP500", "BIGBILLION"] },
    { name: "Croma", rate: 7.0, domain: "croma.com", featured: true,
      desc: "Electronics megastore", coupons: ["CROMA10"] },
    { name: "Samsung", rate: 3.0, domain: "samsung.com",
      desc: "Official Samsung store", coupons: ["SAMSUNG5"] },
    { name: "Boat", rate: 12.0, domain: "boat-lifestyle.com",
      desc: "Audio & wearables", coupons: ["BOAT20"] },
    { name: "Dell", rate: 4.5, domain: "dell.com",
      desc: "Laptops & computers", coupons: ["DELL15"] }
  ],
  "Beauty & Grooming" => [
    { name: "Nykaa", rate: 6.0, domain: "nykaa.com", featured: true,
      desc: "Beauty & wellness products", coupons: ["NYKAA25", "GLOW20"] },
    { name: "Mamaearth", rate: 15.0, domain: "mamaearth.in", featured: true,
      desc: "Natural beauty & baby care", coupons: ["MAMA30"] },
    { name: "The Derma Co", rate: 18.0, domain: "thedermaco.com",
      desc: "Science-backed skincare", coupons: ["DERMA20"] },
    { name: "Plum Goodness", rate: 12.0, domain: "plumgoodness.com",
      desc: "Vegan beauty products", coupons: ["PLUM15"] },
    { name: "Minimalist", rate: 10.0, domain: "beminimalist.co",
      desc: "Honest skincare", coupons: ["MIN10"] },
    { name: "Bombay Shaving Company", rate: 22.0, domain: "bombayshavingcompany.com",
      desc: "Men's grooming", coupons: ["BSC25"] }
  ],
  "Travel" => [
    { name: "MakeMyTrip", rate: 10.0, domain: "makemytrip.com", featured: true,
      desc: "Flights, hotels & holidays", coupons: ["MMTFLIGHT", "HOTEL20"] },
    { name: "Goibibo", rate: 7.5, domain: "goibibo.com",
      desc: "Travel booking platform", coupons: ["GOIBO100"] },
    { name: "Cleartrip", rate: 8.0, domain: "cleartrip.com", featured: true,
      desc: "Flights & hotels", coupons: ["CLEAR50"] },
    { name: "Booking.com", rate: 6.0, domain: "booking.com",
      desc: "Global hotel bookings", coupons: ["BOOK10"] },
    { name: "RedBus", rate: 5.0, domain: "redbus.in",
      desc: "Bus ticket booking", coupons: ["REDBUS50"] },
    { name: "Ola", rate: 3.0, domain: "olacabs.com",
      desc: "Cab rides", coupons: ["OLA50"] }
  ],
  "Food & Grocery" => [
    { name: "Swiggy", rate: 3.0, domain: "swiggy.com", featured: true,
      desc: "Food delivery", coupons: ["SWIGGY50"] },
    { name: "Zomato", rate: 2.5, domain: "zomato.com",
      desc: "Food & dining", coupons: ["ZOMATO60"] },
    { name: "BigBasket", rate: 4.0, domain: "bigbasket.com",
      desc: "Online grocery", coupons: ["BB100"] },
    { name: "Blinkit", rate: 2.0, domain: "blinkit.com",
      desc: "Quick commerce grocery", coupons: ["BLINK20"] },
    { name: "Zepto", rate: 2.5, domain: "zeptonow.com",
      desc: "10-minute grocery delivery", coupons: ["ZEPTO30"] }
  ],
  "Home & Kitchen" => [
    { name: "Pepperfry", rate: 8.0, domain: "pepperfry.com",
      desc: "Furniture & home decor", coupons: ["PEPPER15"] },
    { name: "Wakefit", rate: 10.0, domain: "wakefit.co",
      desc: "Mattresses & furniture", coupons: ["WAKE10"] },
    { name: "IKEA", rate: 3.5, domain: "ikea.com",
      desc: "Home furnishing", coupons: ["IKEA5"] }
  ],
  "Health & Wellness" => [
    { name: "Healthkart", rate: 8.0, domain: "healthkart.com", featured: true,
      desc: "Protein & supplements", coupons: ["HK20"] },
    { name: "MuscleBlaze", rate: 12.0, domain: "muscleblaze.com",
      desc: "Sports nutrition", coupons: ["MB25"] },
    { name: "Truemeds", rate: 15.0, domain: "truemeds.in",
      desc: "Online pharmacy", coupons: ["TRUE10"] },
    { name: "1mg", rate: 10.0, domain: "1mg.com",
      desc: "Medicines & health products", coupons: ["1MG15"] }
  ],
  "Sports & Fitness" => [
    { name: "Decathlon", rate: 5.0, domain: "decathlon.in",
      desc: "Sports equipment", coupons: ["DECA10"] },
    { name: "Cult.fit", rate: 8.0, domain: "cult.fit",
      desc: "Fitness & gym memberships", coupons: ["CULT20"] }
  ],
  "Education" => [
    { name: "Udemy", rate: 15.0, domain: "udemy.com", featured: true,
      desc: "Online courses", coupons: ["UDEMY25"] },
    { name: "Unacademy", rate: 10.0, domain: "unacademy.com",
      desc: "Learning platform", coupons: ["UNA10"] },
    { name: "Coursera", rate: 8.0, domain: "coursera.org",
      desc: "University courses online", coupons: ["COURSE20"] }
  ],
  "Eyewear" => [
    { name: "Lenskart", rate: 9.0, domain: "lenskart.com", featured: true,
      desc: "Eyeglasses & sunglasses", coupons: ["LENS20", "BOGO"] },
    { name: "Titan Eye+", rate: 6.0, domain: "titaneyeplus.com",
      desc: "Premium eyewear", coupons: ["TITAN15"] }
  ],
  "Finance & Recharge" => [
    { name: "GoDaddy", rate: 18.0, domain: "godaddy.com",
      desc: "Domains & hosting", coupons: ["GODADDY20"] },
    { name: "Hostinger", rate: 22.0, domain: "hostinger.in",
      desc: "Web hosting", coupons: ["HOST25"] },
    { name: "Airtel Recharge", rate: 1.5, domain: "airtel.in",
      desc: "Mobile recharge", coupons: [] },
    { name: "Jio Recharge", rate: 1.5, domain: "jio.com",
      desc: "Mobile recharge", coupons: [] }
  ],
  "Jewellery" => [
    { name: "GIVA", rate: 12.0, domain: "giva.co",
      desc: "Silver jewellery", coupons: ["GIVA15"] },
    { name: "CaratLane", rate: 5.0, domain: "caratlane.com",
      desc: "Diamond jewellery", coupons: ["CARAT10"] }
  ]
}.freeze

CATEGORIES = [
  { name: "Fashion", icon: "fashion", desc: "Clothing, footwear & accessories", pos: 1 },
  { name: "Electronics", icon: "electronics", desc: "Mobiles, laptops & gadgets", pos: 2 },
  { name: "Beauty & Grooming", icon: "beauty", desc: "Skincare, makeup & grooming", pos: 3 },
  { name: "Travel", icon: "travel", desc: "Flights, hotels & cabs", pos: 4 },
  { name: "Food & Grocery", icon: "food", desc: "Food delivery & groceries", pos: 5 },
  { name: "Home & Kitchen", icon: "home", desc: "Furniture & home essentials", pos: 6 },
  { name: "Health & Wellness", icon: "health", desc: "Supplements & pharmacy", pos: 7 },
  { name: "Sports & Fitness", icon: "sports", desc: "Gym & sports gear", pos: 8 },
  { name: "Education", icon: "education", desc: "Online courses & learning", pos: 9 },
  { name: "Eyewear", icon: "eyewear", desc: "Glasses & sunglasses", pos: 10 },
  { name: "Finance & Recharge", icon: "finance", desc: "Hosting, domains & recharge", pos: 11 },
  { name: "Jewellery", icon: "jewellery", desc: "Gold, silver & diamond jewellery", pos: 12 }
].freeze

BANNERS = [
  { title: "Upto 50% Cashback", desc: "Shop at 1500+ stores & earn real money", badge: "HOT DEAL",
    link: "/stores", pos: 1 },
  { title: "₹30 Signup Bonus", desc: "Register now & get ₹30 bonus on your first purchase", badge: "NEW USER",
    link: "/register", pos: 2 },
  { title: "Refer & Earn 10%", desc: "Earn 10% of your friends' cashback forever", badge: "REFER",
    link: "/refer-earn", pos: 3 },
  { title: "Beauty Sale", desc: "Upto 22% cashback on Mamaearth, Nykaa & more", badge: "BEAUTY",
    link: "/deals", pos: 4 }
].freeze

AFFILIATE_NETWORKS = [
  { name: "Flipkart Affiliate", slug: "flipkart", type: :flipkart, affiliate_id: "discountpao", tracking_param: "affExtParam1",
    description: "Flipkart Affiliate program — affid + affExtParam1 tracking" },
  { name: "Amazon Associates", slug: "amazon", type: :amazon, affiliate_id: "discountpao-21", tracking_param: "ascsubtag",
    description: "Amazon Associates India — tag + ascsubtag tracking" },
  { name: "Myntra Affiliate", slug: "myntra", type: :myntra, affiliate_id: "discountpao_myntra", tracking_param: "sub_id",
    description: "Myntra affiliate tracking via UTM + sub_id" },
  { name: "Generic Network", slug: "generic", type: :generic, affiliate_id: "dp_generic",
    url_template: "https://{destination_url}?utm_source=discountpao&sub_id={tracking_code}",
    description: "Fallback template for other stores" }
].freeze

STORE_NETWORK_MAP = {
  "Flipkart" => "flipkart",
  "Amazon" => "amazon",
  "Myntra" => "myntra",
  "Ajio" => "myntra"
}.freeze

puts "Seeding affiliate networks..."
AFFILIATE_NETWORKS.each do |net|
  AffiliateNetwork.find_or_create_by!(slug: net[:slug]) do |n|
    n.name = net[:name]
    n.network_type = net[:type]
    n.affiliate_id = net[:affiliate_id]
    n.tracking_param = net[:tracking_param] if net[:tracking_param]
    n.url_template = net[:url_template] if net[:url_template]
    n.postback_secret = "postback_secret_#{net[:slug]}"
    n.description = net[:description]
    n.active = true
  end
end

puts "Seeding categories..."
CATEGORIES.each do |cat|
  Category.find_or_create_by!(name: cat[:name]) do |c|
    c.slug = cat[:name].parameterize
    c.description = cat[:desc]
    c.icon_url = cat[:icon]
    c.position = cat[:pos]
    c.active = true
  end
end

puts "Seeding stores & offers..."
STORE_CATALOG.each do |category_name, stores|
  category = Category.find_by!(name: category_name)

  stores.each_with_index do |store_data, index|
    store = Store.find_or_create_by!(name: store_data[:name]) do |s|
      s.category = category
      s.slug = store_data[:name].parameterize
      s.description = store_data[:desc]
      s.cashback_rate = store_data[:rate]
      s.website_url = "https://#{store_data[:domain]}"
      s.affiliate_url_template = AFFILIATE_TEMPLATE.gsub("{domain}", store_data[:domain])
      s.featured = store_data[:featured] || false
      s.position = index + 1
      s.active = true
    end

    store.update!(
      cashback_rate: store_data[:rate],
      featured: store_data[:featured] || false,
      description: store_data[:desc]
    )

    network_slug = STORE_NETWORK_MAP[store_data[:name]]
    if network_slug
      store.update!(affiliate_network: AffiliateNetwork.find_by!(slug: network_slug))
    end

    Offer.find_or_create_by!(store: store, title: "Upto #{store_data[:rate]}% Cashback") do |o|
      o.description = "Earn upto #{store_data[:rate]}% cashback on every #{store.name} order"
      o.cashback_percentage = store_data[:rate]
      o.offer_type = :cashback
      o.featured = store_data[:featured] || false
      o.active = true
    end

    (store_data[:coupons] || []).each_with_index do |code, i|
      Offer.find_or_create_by!(store: store, title: "#{code} - Extra Savings at #{store.name}") do |o|
        o.description = "Use coupon #{code} for extra discount + cashback"
        o.coupon_code = code
        o.cashback_percentage = store_data[:rate]
        o.offer_type = :coupon
        o.featured = i.zero?
        o.active = true
      end
    end
  end
end

puts "Seeding banners..."
BANNERS.each do |banner|
  Banner.find_or_create_by!(title: banner[:title]) do |b|
    b.description = banner[:desc]
    b.badge_text = banner[:badge]
    b.link_url = banner[:link]
    b.position = banner[:pos]
    b.active = true
  end
end

admin = User.find_or_create_by!(email: "admin@discountpao.com") do |u|
  u.password = "password123"
  u.password_confirmation = "password123"
  u.first_name = "Admin"
  u.last_name = "User"
  u.role = :admin
  u.referral_code = "ADMIN001"
end
admin.update!(role: :admin) unless admin.admin?

employee = User.find_or_create_by!(email: "employee@discountpao.com") do |u|
  u.password = "password123"
  u.password_confirmation = "password123"
  u.first_name = "Support"
  u.last_name = "Agent"
  u.role = :employee
  u.referral_code = "EMP001"
end

vendor = User.find_or_create_by!(email: "vendor@discountpao.com") do |u|
  u.password = "password123"
  u.password_confirmation = "password123"
  u.first_name = "Store"
  u.last_name = "Partner"
  u.role = :vendor
  u.referral_code = "VEND001"
end

Store.limit(5).update_all(vendor_id: vendor.id)

puts "Seeding app settings..."
AppSetting.set("signup_bonus", 30, value_type: "integer", description: "Signup bonus amount in INR")
AppSetting.set("referral_commission_rate", 10, value_type: "float", description: "Referral commission percentage")
AppSetting.set("min_withdrawal_amount", 250, value_type: "integer", description: "Minimum withdrawal amount")
AppSetting.set("platform_name", "Discount Pao", description: "Platform display name")
AppSetting.set("default_cashback_rate", 5, value_type: "float", description: "Default cashback rate for new stores")

demo = User.find_or_create_by!(email: "demo@discountpao.com") do |u|
  u.password = "password123"
  u.password_confirmation = "password123"
  u.first_name = "Demo"
  u.last_name = "User"
  u.referral_code = "DEMO30"
end
ReferralService.grant_signup_bonus!(demo) unless demo.wallet.wallet_transactions.exists?(description: "Signup bonus")

puts "=" * 60
puts "Seeded #{Category.count} categories"
puts "Seeded #{Store.count} stores"
puts "Seeded #{Offer.count} offers (#{Offer.where.not(coupon_code: [nil, '']).count} with coupon codes)"
puts "Seeded #{Banner.count} banners"
puts "Admin:    admin@discountpao.com / password123"
puts "Employee: employee@discountpao.com / password123"
puts "Vendor:   vendor@discountpao.com / password123"
puts "Demo:     demo@discountpao.com / password123 (₹30 signup bonus)"
puts "=" * 60
