Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  devise_for :users

  root "dashboard#landing"
  get "dashboard" => "dashboard#show"
  get "stats" => "dashboard#stats"
  get "habits" => "habits#index"

  resources :habits, only: %i[create update destroy] do
    member do
      post :toggle_archive
      post :complete
      post :fail
    end
  end
end
