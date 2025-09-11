Rails.application.routes.draw do
  root "personas#index"
  resources :personas
end
