# 店铺控制器
# 负责店铺的增删改查以及商品展示
class StoresController < ApplicationController
  before_action :require_login, except: %i[index show]
  before_action :set_store, only: %i[show edit update destroy publish archive]
  before_action :authorize_store!, only: %i[edit update destroy publish archive]

  def index
    @stores = Store.includes(:user).published.recent
  end

  def show
    @products = @store.products.in_stock
  end

  def new
    @store = current_user.stores.build
  end

  def create
    @store = current_user.stores.build(store_params)
    if @store.save
      redirect_to @store, notice: '店铺创建成功'
    else
      flash.now[:alert] = @store.errors.full_messages.to_sentence
      render :new
    end
  end

  def edit; end

  def update
    if @store.update(store_params)
      redirect_to @store, notice: '店铺更新成功'
    else
      flash.now[:alert] = @store.errors.full_messages.to_sentence
      render :edit
    end
  end

  def destroy
    @store.destroy
    redirect_to stores_path, notice: '店铺已删除'
  end

  def publish
    @store.publish!
    redirect_to @store, notice: '店铺已发布'
  end

  def archive
    @store.archive!
    redirect_to @store, notice: '店铺已归档'
  end

  private

  def set_store
    @store = Store.find(params[:id])
  end

  def store_params
    params.require(:store).permit(:name, :description, :status)
  end

  def authorize_store!
    redirect_to stores_path, alert: '无权限操作该店铺' unless @store.user == current_user
  end
end
