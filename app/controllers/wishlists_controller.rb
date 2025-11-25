# 愿望清单控制器
# 负责用户愿望清单的管理
class WishlistsController < ApplicationController
  before_action :require_login
  before_action :set_wishlist, only: %i[show edit update destroy]
  before_action :authorize_wishlist!, only: %i[edit update destroy]

  def index
    @wishlists = current_user.wishlists.recent
  end

  def show
    @wishlist_items = @wishlist.wishlist_items.by_priority.includes(:product)
  end

  def new
    @wishlist = current_user.wishlists.build
  end

  def create
    @wishlist = current_user.wishlists.build(wishlist_params)
    if @wishlist.save
      redirect_to @wishlist, notice: '愿望清单创建成功'
    else
      flash.now[:alert] = @wishlist.errors.full_messages.to_sentence
      render :new
    end
  end

  def edit; end

  def update
    if @wishlist.update(wishlist_params)
      redirect_to @wishlist, notice: '愿望清单更新成功'
    else
      flash.now[:alert] = @wishlist.errors.full_messages.to_sentence
      render :edit
    end
  end

  def destroy
    @wishlist.destroy
    redirect_to wishlists_path, notice: '愿望清单已删除'
  end

  private

  def set_wishlist
    @wishlist = Wishlist.find(params[:id])
  end

  def wishlist_params
    params.require(:wishlist).permit(:name, :description)
  end

  def authorize_wishlist!
    redirect_to wishlists_path, alert: '无权限操作该愿望清单' unless @wishlist.user == current_user
  end
end
