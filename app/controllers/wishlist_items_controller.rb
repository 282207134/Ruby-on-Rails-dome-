# 愿望清单项目控制器
# 负责向愿望清单添加或移除商品
class WishlistItemsController < ApplicationController
  before_action :require_login
  before_action :set_wishlist
  before_action :authorize_wishlist!

  def create
    product = Product.find(params[:product_id])
    @wishlist_item = @wishlist.wishlist_items.build(
      product: product, 
      note: params[:note], 
      priority: params[:priority] || 0
    )

    if @wishlist_item.save
      redirect_to @wishlist, notice: '商品已添加到愿望清单'
    else
      redirect_to @wishlist, alert: @wishlist_item.errors.full_messages.to_sentence
    end
  end

  def destroy
    @wishlist_item = @wishlist.wishlist_items.find(params[:id])
    @wishlist_item.destroy
    redirect_to @wishlist, notice: '商品已从愿望清单中移除'
  end

  private

  def set_wishlist
    @wishlist = Wishlist.find(params[:wishlist_id])
  end

  def authorize_wishlist!
    redirect_to wishlists_path, alert: '无权限操作该愿望清单' unless @wishlist.user == current_user
  end
end
