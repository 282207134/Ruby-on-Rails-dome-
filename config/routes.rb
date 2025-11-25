Rails.application.routes.draw do
  # 店铺展示主页
  root 'stores#index'

  # 用户注册和登录
  resource :registration, only: %i[new create]
  resource :session, only: %i[new create destroy]

  # 店铺和商品管理
  resources :stores do
    resources :products
    member do
      patch :publish
      patch :archive
    end
  end

  # 愿望清单
  resources :wishlists do
    resources :wishlist_items, only: %i[create destroy]
  end

  # API路由
  namespace :api do
    namespace :v1 do
      resources :stores, only: %i[index show]
      resources :wishlists, only: %i[index create destroy]
    end
  end
end
