Rails.application.routes.draw do
  resources :projects, only: [ :index, :destroy ]

  resources :projects, only: [] do
    resources :tasks, only: [ :index ]
  end

  resources :tasks, only: [ :destroy, :edit, :update ]

  root "projects#index"
end
