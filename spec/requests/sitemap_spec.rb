# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Sitemap", type: :request do
  it "returns XML sitemap with stores and categories" do
    store = create(:store)
    category = create(:category)

    get "/sitemap.xml"

    expect(response).to have_http_status(:ok)
    expect(response.content_type).to include("xml")
    expect(response.body).to include(store.slug)
    expect(response.body).to include(category.slug)
    expect(response.body).to include("/stores")
  end
end
