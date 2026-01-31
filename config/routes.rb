Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  root "urls#index"

  resources :urls, only: [ :index, :create ]

  get "/:short_code", to: "urls#show", as: :short
end
