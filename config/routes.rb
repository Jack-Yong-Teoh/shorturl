Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  root "urls#new"

  resources :urls, only: [ :index, :create, :show ]

  get "/about", to: "pages#about", as: :about

  get "/:short_code", to: "urls#visit", as: :short
end
