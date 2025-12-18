Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  root to: "pages#home"

  resources :rooms, only: [:index, :show] do
    resources :bookings, only: [:create]
  end
end
