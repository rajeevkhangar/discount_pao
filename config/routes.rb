Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  namespace :api do
    namespace :v1 do
      post "auth/register", to: "auth#register"
      post "auth/login", to: "auth#login"
      get "auth/me", to: "auth#me"

      get "search", to: "search#index"
      get "deals", to: "deals#index"
      get "banners", to: "banners#index"
      get "dashboard", to: "dashboard#show"

      resources :categories, only: [:index, :show]
      resources :stores, only: [:index, :show]
      resources :offers, only: [:index, :show]

      resources :clicks, only: [:index, :create] do
        post :simulate_purchase, on: :member
      end

      resource :wallet, only: [:show] do
        get :transactions, on: :member
      end

      resource :referrals, only: [:show]
      resources :cashback_transactions, only: [:index, :show]
      resources :withdrawals, only: [:index, :show, :create]
    end
  end
end
