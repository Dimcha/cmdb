Rails.application.routes.draw do
  devise_for :users
  root 'dashboard#index'

  resources :configuration_items
  resources :relationships, only: %i[create destroy]

  namespace :api do
    namespace :v1 do
      resources :configuration_items, only: %i[index show]
    end
  end

  get 'dashboard', to: 'dashboard#index'
end
