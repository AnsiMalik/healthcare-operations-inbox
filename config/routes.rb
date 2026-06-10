Rails.application.routes.draw do
  get "appointment_requests/new"
  get "appointment_requests/create"
  get "inbox/index"
  root "home#index"

  devise_for :users

  devise_scope :user do
    delete "/users/sign_out", to: "devise/sessions#destroy"
  end

  get "dashboard", to: "dashboard#index"

  get "up" => "rails/health#show", as: :rails_health_check

  get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
  get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  resources :appointment_requests, only: [:new, :create]

get "inbox", to: "inbox#index"

resources :appointment_requests do
  member do
    patch :move_to_review
    patch :assign
    patch :complete
  end
end
end