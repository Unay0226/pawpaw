Rails.application.routes.draw do
  
resources :cafes, only: [:index, :new, :create, :show, :edit, :update, :destroy]
  devise_for :users
  
get 'hello/index' => 'hello#index'
root 'hello#index'

 get 'hello/link' => 'hello#link'

 

resources :tweets do
  resource :like, only: [:create, :destroy]
end

resources :perfumes, only: [:new, :create, :show]
resources :quizzes, only: [:new, :create, :show]
resources :shops
resources :infos

get "activities", to: "activities#index"

resources :animals, only: [:show]

end

