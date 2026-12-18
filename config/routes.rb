Rails.application.routes.draw do
  root "home#index"

  get    "/signup",      to: "users#new",            as: :signup
  post   "/signup",      to: "users#create"
  get    "/login",       to: "sessions#new",         as: :login
  post   "/login",       to: "sessions#create"
  post   "/guest_login", to: "sessions#guest_login", as: :guest_login
  delete "/logout",      to: "sessions#destroy",     as: :logout
  
  resources :spots, only: [:index, :new, :create]
  resources :photo_posts, only: [:index, :new, :create]
  resources :point_transactions, only: [:index, :new, :create]

  namespace :admin do
    resources :photo_posts, only: [:index] do
      member do
        patch :approve
        patch :reject
      end
    end
  end
end