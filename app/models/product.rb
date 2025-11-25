# 商品模型
# 存储商品的详细信息，属于某个店铺
class Product < ApplicationRecord
  # 关联关系
  belongs_to :store
  has_many :wishlist_items, dependent: :destroy
  has_many :wishlists, through: :wishlist_items

  # 验证
  validates :name, presence: { message: '商品名称不能为空' }
  validates :price, presence: { message: '价格不能为空' }, 
                    numericality: { greater_than_or_equal_to: 0, message: '价格必须大于等于0' }
  validates :stock, numericality: { only_integer: true, greater_than_or_equal_to: 0, message: '库存必须是非负整数' }
  validates :status, inclusion: { in: %w[available out_of_stock discontinued], message: '状态必须为 available/out_of_stock/discontinued' }

  # 作用域
  scope :available, -> { where(status: 'available') }
  scope :in_stock, -> { where('stock > ?', 0) }
  scope :price_range, ->(min, max) { where(price: min..max) }

  # 回调
  before_save :update_status_by_stock

  # 实例方法
  
  # 检查库存是否充足
  def in_stock?
    stock > 0
  end

  # 减少库存
  def decrease_stock!(quantity)
    raise '库存不足' if stock < quantity
    update!(stock: stock - quantity)
  end

  # 增加库存
  def increase_stock!(quantity)
    update!(stock: stock + quantity)
  end

  private

  # 根据库存自动更新状态
  def update_status_by_stock
    self.status = 'out_of_stock' if stock <= 0 && status == 'available'
  end
end
