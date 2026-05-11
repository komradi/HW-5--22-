Rails.application.routes.draw do
  # Defines the root path route ("/")
  root "posts#index"

  # RESTful routes for posts
  resources :posts

  # Health check route
  get "up" => "rails/health#show", as: :rails_health_check
end
