# API - 愿望清单控制器
# 提供用户愿望清单的JSON API
module Api
  module V1
    class WishlistsController < BaseController
      before_action :set_user

      # GET /api/v1/wishlists
      def index
        wishlists = @user.wishlists.includes(:products)
        render json: wishlists.as_json(include: { products: { only: [:id, :name, :price] } })
      end

      # POST /api/v1/wishlists
      def create
        wishlist = @user.wishlists.build(wishlist_params)
        if wishlist.save
          render json: wishlist, status: :created
        else
          render json: { errors: wishlist.errors.full_messages }, status: :unprocessable_entity
        end
      end

      # DELETE /api/v1/wishlists/:id
      def destroy
        wishlist = @user.wishlists.find(params[:id])
        wishlist.destroy
        render json: { message: '愿望清单已删除' }
      end

      private

      def set_user
        @user = User.find_by(id: params[:user_id]) || User.first
        render json: { error: '用户不存在' }, status: :not_found unless @user
      end

      def wishlist_params
        params.require(:wishlist).permit(:name, :description)
      end
    end
  end
end
