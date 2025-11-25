# 商品控制器
# 负责店铺内商品的管理
class ProductsController < ApplicationController
  before_action :require_login
  before_action :set_store
  before_action :authorize_store!
  before_action :set_product, only: %i[show edit update destroy]

  def index
    @products = @store.products
  end

  def show; end

  def new
    @product = @store.products.build
  end

  def create
    @product = @store.products.build(product_params)
    if @product.save
      redirect_to store_product_path(@store, @product), notice: '商品创建成功'
    else
      flash.now[:alert] = @product.errors.full_messages.to_sentence
      render :new
    end
  end

  def edit; end

  def update
    if @product.update(product_params)
      redirect_to store_product_path(@store, @product), notice: '商品更新成功'
    else
      flash.now[:alert] = @product.errors.full_messages.to_sentence
      render :edit
    end
  end

  def destroy
    @product.destroy
    redirect_to store_products_path(@store), notice: '商品已删除'
  end

  private

  def set_store
    @store = Store.find(params[:store_id])
  end

  def set_product
    @product = @store.products.find(params[:id])
  end

  def product_params
    params.require(:product).permit(:name, :description, :price, :stock, :status)
  end

  def authorize_store!
    redirect_to stores_path, alert: '无权限操作该店铺' unless @store.user == current_user
  end
end
