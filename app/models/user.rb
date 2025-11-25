# 用户模型
# 处理用户的认证、验证和关联关系
class User < ApplicationRecord
  # 使用 bcrypt 进行密码加密
  has_secure_password

  # 关联关系
  has_many :stores, dependent: :destroy
  has_many :wishlists, dependent: :destroy

  # 验证规则
  validates :email, presence: { message: '邮箱不能为空' },
                    uniqueness: { message: '邮箱已被注册' },
                    format: { with: URI::MailTo::EMAIL_REGEXP, message: '邮箱格式不正确' }
  
  validates :username, presence: { message: '用户名不能为空' },
                       length: { minimum: 3, maximum: 20, message: '用户名长度必须在3-20个字符之间' }

  validates :password, length: { minimum: 6, message: '密码长度至少为6个字符' }, if: :password_digest_changed?

  # 归一化邮箱为小写
  before_save :normalize_email

  # 实例方法
  
  # 获取用户所有商品（通过店铺）
  def products
    Product.where(store_id: stores.pluck(:id))
  end

  # 检查是否拥有某个店铺
  def owns_store?(store)
    stores.include?(store)
  end

  private

  def normalize_email
    self.email = email.downcase.strip if email.present?
  end
end
