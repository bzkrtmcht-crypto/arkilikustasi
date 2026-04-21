Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  root "pages#home"
  get "hizmetler", to: "pages#services", as: :services
  get "galeri",    to: "pages#gallery",  as: :gallery
  get "hakkimda",  to: "pages#about",    as: :about
end
