Rails.application.routes.draw do
  post "/graphql", to: "graphql#execute"

  get "up" => "rails/health#show", as: :rails_health_check
  get "out/:tracking_code", to: "out#show", as: :affiliate_out
  get "sitemap.xml", to: "sitemap#index", defaults: { format: "xml" }

  namespace :admin do
    get "login", to: "sessions#new"
    post "login", to: "sessions#create"
    delete "logout", to: "sessions#destroy"

    root "dashboard#index"

    resources :reports, only: [:index]
    resources :categories
    resources :stores
    resources :offers
    resources :banners
    resources :clicks, only: %i[index show]
    resources :users, only: %i[index show edit update]
    resources :referrals, only: %i[index show]
    resources :support_tickets

    get "settings", to: "settings#index"
    patch "settings", to: "settings#update"
    get "commissions", to: "commissions#index"
    patch "commissions", to: "commissions#update"

    resources :withdrawals, only: %i[index show] do
      member do
        post :process_withdrawal
        post :reject
      end
    end

    resources :cashback_transactions, only: %i[index show] do
      member do
        post :confirm
        post :reject
      end
    end

    resources :affiliate_networks
    resources :affiliate_conversions, only: %i[index show] do
      member do
        post :confirm
        post :reject
      end
    end
  end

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
      resources :products, only: [:index, :show]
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

      resources :affiliate_networks, only: [:index]
      namespace :affiliate do
        post "postback/:network_slug", to: "postbacks#create"
      end
    end
  end
end
