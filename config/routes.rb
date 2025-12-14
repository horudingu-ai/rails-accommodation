Rails.application.routes.draw do
  # ルート（アプリ起動時はログインフォーム）
  root "users#login_form"

  # ユーザー登録
  get  "/signup", to: "users#new",    as: "new_user"
  post "/signup", to: "users#create", as: "users"

  # ユーザー個別ページや編集
  resources :users, only: [:show, :edit, :update]

  # ログイン・ログアウト
  get    "/login",  to: "users#login_form", as: "login"
  post   "/login",  to: "users#login"
 
delete '/logout', to: 'sessions#destroy', as: 'logout'


  # rooms + nested reservations
  resources :rooms, only: [:index, :show, :new, :create] do
    collection do
      get :search
    end
    resources :reservations, only: [:new, :create]
  end

  # 独立した予約一覧・詳細ページ
  resources :reservations, only: [:index, :show]


end
