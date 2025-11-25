# 店铺模型
# 用于管理店铺基本信息及其关联的商品
class Store < ApplicationRecord
  # 关联关系
  belongs_to :user
  has_many :products, dependent: :destroy

  # 验证
  validates :name, presence: { message: '店铺名称不能为空' }
  validates :status, inclusion: { in: %w[draft published archived], message: '状态必须为 draft/published/archived' }

  # 状态机示例
  enum status: {
    draft: 'draft',
    published: 'published',
    archived: 'archived'
  }

  # 作用域
  scope :published, -> { where(status: 'published') }
  scope :recent, -> { order(created_at: :desc) }

  # 实例方法
  def publish!
    update!(status: 'published')
  end

  def archive!
    update!(status: 'archived')
  end
end
