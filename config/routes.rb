Rails.application.routes.draw do
  devise_for :companies
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  namespace :platform_admin do
    root to: "home#index"
    resources :companies
    # Use Devise sessions controller inside namespace for platform admin login flow
    devise_scope :company do
      get "sign_in", to: "sessions#new", as: :new_company_session
      post "sign_in", to: "sessions#create", as: :company_session
      delete "sign_out", to: "sessions#destroy", as: :destroy_company_session
    end
  end

  # Mount platform admin at /platform_admin
  get "/platform_admin", to: redirect("/platform_admin")

  # Root path shows current tenant or a message when none
  root to: "home#index"
end
