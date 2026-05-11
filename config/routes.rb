Rails.application.routes.draw do
  root "home#index"

  post "/signup", to: "auth#signup"
  post "/login", to: "auth#login"
end