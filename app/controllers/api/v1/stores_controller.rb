# API - 店铺控制器
# 提供店铺的JSON API接口
module Api
  module V1
    class StoresController < BaseController
      # GET /api/v1/stores
      # 获取所有已发布的店铺列表
      def index
        @stores = Store.published.recent
        render json: @stores.as_json(include: { user: { only: [:username] } })
      end

      # GET /api/v1/stores/:id
      # 获取单个店铺详情及商品列表
      def show
        @store = Store.find(params[:id])
        render json: @store.as_json(include: {
          user: { only: [:username] },
          products: { only: [:id, :name, :description, :price, :stock, :status] }
        })
      end
    end
  end
end
