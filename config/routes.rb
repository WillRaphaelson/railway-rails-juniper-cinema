Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check
  root "showtimes#index"
  get "showtimes" => "showtimes#index", as: :showtimes
  get "films/:slug" => "showtimes#show", as: :film
end
