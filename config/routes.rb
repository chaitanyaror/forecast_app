Rails.application.routes.draw do
  root 'forecasts#new'
  resource :forecast, only: [:new, :create, :show]
end
