Rails.application.routes.draw do
  root "links#new"

  resources :links, only: [:new, :create, :show]

  # rota para redirecionamento do link curto
  get '/:short_code', to: 'links#redirect', as: :short
end
