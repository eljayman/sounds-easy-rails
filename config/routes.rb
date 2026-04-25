Rails.application.routes.draw do
  devise_for :users, controllers: {
    registrations: "users/registrations"
  }

  root "pages#home"

  resources :sounds, only: [:index]
  get "soundboard", to: "soundboard#show", as: :soundboard
  post "user_sounds", to: "user_sounds#create", as: :user_sounds
  delete "user_sounds/:sound_id", to: "user_sounds#destroy", as: :user_sound

  get "up" => "rails/health#show", as: :rails_health_check
end
