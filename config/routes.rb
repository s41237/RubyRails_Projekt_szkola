Rails.application.routes.draw do
  resources :couriers
  resources :packages
  resources :additional_services
  resources :package_services

  # Strona startowa – np. lista paczek
  root "packages#index"
end