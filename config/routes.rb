Rails.application.routes.draw do
  resources :events, only: %i[new create show edit update destory]  do
    resources :tickets, only: %i[new create destory]
  end
  root "welcome#index"
  get "auth/:provider/callback" => "sessions#create"
  delete "/logout" => "sessions#destroy"

  resources :retirements, only:  %i[new create]
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check
  get "status" => "status#index", defaults: { format: "json" }

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"
end
