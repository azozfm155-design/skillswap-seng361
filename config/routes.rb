Rails.application.routes.draw do
  root "posts#index"
  resources :posts, only: [ :create, :destroy ]
  resources :matches, only: [ :create, :update ]
  get "login", to: "sessions#new"
  post "login", to: "sessions#create"
  post "register", to: "sessions#register"
  delete "logout", to: "sessions#destroy"
end
