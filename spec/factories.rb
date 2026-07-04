# frozen_string_literal: true

FactoryBot.define do
  factory :user do
    sequence(:email) { |n| "user#{n}@example.com" }
    password { "password123" }
    password_confirmation { "password123" }
    first_name { Faker::Name.first_name }
    last_name { Faker::Name.last_name }
    phone { Faker::PhoneNumber.phone_number }
    status { :active }
    role { :customer }

    trait :customer do
      role { :customer }
    end

    trait :employee do
      role { :employee }
    end

    trait :vendor do
      role { :vendor }
    end

    trait :admin do
      role { :admin }
    end

    trait :suspended do
      status { :suspended }
    end
  end

  factory :wallet do
    user
    balance { 0.0 }
    pending_balance { 0.0 }
    total_earned { 0.0 }
    total_withdrawn { 0.0 }
  end

  factory :category do
    sequence(:name) { |n| "Category #{n}" }
    sequence(:slug) { |n| "category-#{n}" }
    description { Faker::Lorem.paragraph }
    active { true }
    position { 1 }
  end

  factory :store do
    category
    sequence(:name) { |n| "Store #{n}" }
    description { Faker::Lorem.paragraph }
    website_url { Faker::Internet.url }
    affiliate_url_template { "https://example.com?uid={user_id}&cid={click_id}" }
    cashback_rate { 5.0 }
    active { true }
    featured { false }
    position { 1 }

    trait :with_vendor do
      association :vendor, factory: %i[user vendor]
    end
  end

  factory :offer do
    store
    title { "Special Cashback Offer" }
    description { Faker::Lorem.sentence }
    cashback_percentage { 5.0 }
    offer_type { :cashback }
    active { true }
    featured { false }
  end

  factory :affiliate_network do
    sequence(:name) { |n| "Network #{n}" }
    sequence(:slug) { |n| "network-#{n}" }
    network_type { :generic }
    affiliate_id { "aff_123" }
    tracking_param { "sub_id" }
    active { true }
    postback_secret { "test_secret" }

    trait :flipkart do
      name { "Flipkart Affiliate" }
      slug { "flipkart-test" }
      network_type { :flipkart }
      affiliate_id { "testaffid" }
      tracking_param { "affExtParam1" }
    end

    trait :amazon do
      name { "Amazon Associates" }
      slug { "amazon-test" }
      network_type { :amazon }
      affiliate_id { "testtag-21" }
      tracking_param { "ascsubtag" }
    end
  end

  factory :click do
    user
    store
    affiliate_url { "https://example.com/affiliate" }
    destination_url { "https://example.com/affiliate" }
    clicked_at { Time.current }
    ip_address { "127.0.0.1" }
    user_agent { "RSpec Test Agent" }
    status { :created }
  end

  factory :cashback_transaction do
    user
    store
    order_amount { 1000.0 }
    cashback_amount { 50.0 }
    status { :pending }
    purchase_date { Time.current }
  end

  factory :wallet_transaction do
    user
    wallet { user.wallet }
    amount { 50.0 }
    transaction_type { :credit }
    status { :confirmed }
    description { "Test transaction" }
    balance_after { 50.0 }
  end

  factory :withdrawal do
    user
    amount { 300.0 }
    payment_method { :upi }
    payment_details { { upi_id: "user@upi" } }
    status { :pending }
  end

  factory :banner do
    title { "Test Banner" }
    description { "Banner description" }
    badge_text { "HOT" }
    link_url { "/stores" }
    position { 1 }
    active { true }
  end

  factory :support_ticket do
    user
    subject { "Payment issue" }
    description { "I have not received my cashback" }
    status { :open }
    priority { :medium }
  end

  factory :app_setting do
    sequence(:key) { |n| "setting_#{n}" }
    value { "test" }
    value_type { "string" }
  end
end
