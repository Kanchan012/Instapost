Rails.application.routes.draw do
  root 'posts#index'

  resources :posts do
    resources :comments, only: [:create, :destroy]
     resources :upvotes, only: :create, controller: 'posts/upvotes'
  resources :downvotes, only: :create, controller: 'posts/downvotes'
  end

  resources :users, only: [:new, :create]
  get 'signup', to: 'users#new', as: 'signup'

  resources :sessions, only: [:new, :create, :destroy]
  get 'login', to: 'sessions#new', as: 'login'
  post 'login', to: 'sessions#create'
  delete 'logout', to: 'sessions#destroy', as: 'logout'
end
