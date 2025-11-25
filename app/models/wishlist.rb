# 愿望清单模型
# 用户可以创建多个愿望清单，每个清单包含多个商品
class Wishlist < ApplicationRecord
  # 关联关系
  belongs_to :user
  has_many :wishlist_items, dependent: :destroy
  has_many :products, through: :wishlist_items

  # 验证
  validates :name, presence: { message: '清单名称不能为空' }
  validates :description, length: { maximum: 500, message: '备注不能超过500字' }

  # 作用域
  scope :recent, -> { order(created_at: :desc) }

  # 实例方法
  
  # 向愿望清单添加商品
  def add_product(product, note: nil, priority: 0)
    wishlist_items.create!(product: product, note: note, priority: priority)
  end

  # 移除商品
  def remove_product(product)
    wishlist_items.find_by(product: product)&.destroy
  end

  # 检查商品是否在清单中
  def include_product?(product)
    products.exists?(product.id)
  end
end
