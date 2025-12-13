Rails.application.routes.draw do
  # ルートはログイン画面に
  root "users#login_form"

  # ユーザー登録
  get  "/signup", to: "users#new",    as: "new_user"
  post "/signup", to: "users#create", as: "users"

  # ログイン（UsersControllerで処理）
  get    "/login",  to: "users#login_form", as: "login"
  post   "/login",  to: "users#login"
  delete "/logout", to: "users#logout",   as: "logout"

  # rooms
  resources :rooms, only: [:index, :show, :new, :create] do
    collection do
      get :search
    end
  end

  # reservations
  resources :reservations
end
