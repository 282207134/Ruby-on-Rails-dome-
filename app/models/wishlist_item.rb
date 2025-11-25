# 愿望清单项目模型
# 表示愿望清单中的一个商品，包含优先级和备注
class WishlistItem < ApplicationRecord
  # 关联关系
  belongs_to :wishlist
  belongs_to :product

  # 验证
  validates :product_id, uniqueness: { scope: :wishlist_id, message: '该商品已在清单中' }
  validates :priority, numericality: { only_integer: true, message: '优先级必须是整数' }

  # 作用域
  scope :by_priority, -> { order(priority: :desc) }
  scope :recent, -> { order(created_at: :desc) }

  # 实例方法
  
  # 设置为高优先级
  def set_high_priority!
    update!(priority: 10)
  end

  # 设置为低优先级
  def set_low_priority!
    update!(priority: 0)
  end
end
