Rails.application.routes.draw do
  root "links#new"
  devise_for :users
  
  resources :links, only: [:new, :create, :show]
  get '/:short_code', to: 'links#redirect', as: :short
end
