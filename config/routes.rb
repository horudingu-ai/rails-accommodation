Rails.application.routes.draw do
  # ルート
  root "users#login_form"

# ユーザー登録
get  "/signup", to: "users#new"
post "/signup", to: "users#create"

  # ログイン・ログアウト
  get    "/login",  to: "users#login_form", as: "login"
  post   "/login",  to: "users#login"
  delete "/logout", to: "users#logout", as: "logout"

  # ユーザー
  resources :users, only: [:show, :edit, :update]

  #アカウントページ
get "/account", to: "users#account", as: :account


  # rooms
  resources :rooms, only: [:index, :show, :new, :create] do
    collection do
      get :search
    end
    resources :reservations, only: [:new, :create]
  end

  # 予約一覧・詳細
  resources :reservations, only: [:index, :show]
end

