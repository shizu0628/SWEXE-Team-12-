Rails.application.routes.draw do
  root "home#index"

  get    "login",  to: "sessions#new"
  post   "login",  to: "sessions#create"
  delete "logout", to: "sessions#destroy"

  resources :spots, only: [:index, :show]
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