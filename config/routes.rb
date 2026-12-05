Rails.application.routes.draw do
  
resources :cafes, only: [:index, :show]

  devise_for :users
  
get 'hello/index' => 'hello#index'
root 'hello#index'

 get 'hello/link' => 'hello#link'

 

resources :tweets, only: [:index, :new, :create] do
resource :like, only: [:create, :destroy]
end
resources :perfumes, only: [:new, :create, :show]
 resources :quizzes, only: [:new, :create, :show]

get "activities", to: "activities#index"

resources :animals, only: [:show]

end
