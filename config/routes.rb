Rails.application.routes.draw do
  get "home/top"
  get 'tweets/show' => 'tweets#show'

  devise_for :users

  # For details on the DSL available within this file, see http://guides.rubyonrails.org/routing.html

  resources :tweets
  resources :perfumes
  resources :tags, except: [:show]
  root 'home#top'

end