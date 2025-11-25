# 文档 05：数据模型详细说明

本项目包含 5 个核心数据模型，分别对应不同的业务实体。

## 1. User（用户模型）

### 字段说明

| 字段 | 类型 | 说明 | 必填 |
|------|------|------|------|
| email | string | 用户邮箱，用于登录 | ✓ |
| password_digest | string | 加密后的密码 | ✓ |
| username | string | 用户名 | ✓ |
| phone | string | 手机号 | - |
| address | text | 地址 | - |
| created_at | datetime | 创建时间 | 自动 |
| updated_at | datetime | 更新时间 | 自动 |

### 关联关系
- `has_many :stores` - 一个用户可以拥有多个店铺
- `has_many :wishlists` - 一个用户可以有多个愿望清单

### 验证规则
```ruby
validates :email, presence: true, uniqueness: true
validates :username, presence: true, length: { minimum: 3, maximum: 20 }
validates :password, length: { minimum: 6 }
```

### 常用方法
```ruby
user = User.find_by(email: 'test@example.com')
user.authenticate('password')  # 验证密码
user.stores                    # 获取用户所有店铺
user.products                  # 获取用户所有商品
```

---

## 2. Store（店铺模型）

### 字段说明

| 字段 | 类型 | 说明 | 必填 |
|------|------|------|------|
| name | string | 店铺名称 | ✓ |
| description | text | 店铺描述 | - |
| status | string | 状态（draft/published/archived） | ✓ |
| user_id | integer | 所属用户ID | ✓ |
| created_at | datetime | 创建时间 | 自动 |
| updated_at | datetime | 更新时间 | 自动 |

### 关联关系
- `belongs_to :user` - 店铺属于某个用户
- `has_many :products` - 一个店铺可以有多个商品

### 状态机
```ruby
enum status: {
  draft: 'draft',           # 草稿
  published: 'published',   # 已发布
  archived: 'archived'      # 已归档
}
```

### 作用域
```ruby
Store.published  # 所有已发布的店铺
Store.recent     # 按时间倒序排列
```

### 常用方法
```ruby
store = Store.find(1)
store.publish!   # 发布店铺
store.archive!   # 归档店铺
```

---

## 3. Product（商品模型）

### 字段说明

| 字段 | 类型 | 说明 | 必填 |
|------|------|------|------|
| name | string | 商品名称 | ✓ |
| description | text | 商品描述 | - |
| price | decimal | 价格（精度10，小数2位） | ✓ |
| stock | integer | 库存数量 | ✓ |
| status | string | 状态 | ✓ |
| store_id | integer | 所属店铺ID | ✓ |
| created_at | datetime | 创建时间 | 自动 |
| updated_at | datetime | 更新时间 | 自动 |

### 关联关系
- `belongs_to :store` - 商品属于某个店铺
- `has_many :wishlist_items` - 可以被添加到多个愿望清单
- `has_many :wishlists, through: :wishlist_items`

### 验证规则
```ruby
validates :name, presence: true
validates :price, numericality: { greater_than_or_equal_to: 0 }
validates :stock, numericality: { only_integer: true, greater_than_or_equal_to: 0 }
```

### 作用域
```ruby
Product.available           # 所有可购买商品
Product.in_stock            # 有库存的商品
Product.price_range(10, 50) # 价格在10-50之间的商品
```

### 常用方法
```ruby
product = Product.find(1)
product.in_stock?              # 检查是否有库存
product.decrease_stock!(5)     # 减少库存
product.increase_stock!(10)    # 增加库存
```

---

## 4. Wishlist（愿望清单模型）

### 字段说明

| 字段 | 类型 | 说明 | 必填 |
|------|------|------|------|
| name | string | 清单名称 | ✓ |
| description | text | 清单描述 | - |
| user_id | integer | 所属用户ID | ✓ |
| created_at | datetime | 创建时间 | 自动 |
| updated_at | datetime | 更新时间 | 自动 |

### 关联关系
- `belongs_to :user` - 清单属于某个用户
- `has_many :wishlist_items` - 一个清单包含多个项目
- `has_many :products, through: :wishlist_items`

### 常用方法
```ruby
wishlist = Wishlist.find(1)
wishlist.add_product(product, note: '备注', priority: 10)  # 添加商品
wishlist.remove_product(product)                          # 移除商品
wishlist.include_product?(product)                        # 检查商品是否在清单中
```

---

## 5. WishlistItem（愿望清单项目模型）

### 字段说明

| 字段 | 类型 | 说明 | 必填 |
|------|------|------|------|
| wishlist_id | integer | 所属清单ID | ✓ |
| product_id | integer | 商品ID | ✓ |
| note | text | 备注 | - |
| priority | integer | 优先级（数字越大优先级越高） | - |
| created_at | datetime | 创建时间 | 自动 |
| updated_at | datetime | 更新时间 | 自动 |

### 关联关系
- `belongs_to :wishlist` - 项目属于某个清单
- `belongs_to :product` - 项目关联某个商品

### 验证规则
```ruby
validates :product_id, uniqueness: { scope: :wishlist_id }  # 同一商品在同一清单中只能出现一次
validates :priority, numericality: { only_integer: true }
```

### 作用域
```ruby
WishlistItem.by_priority  # 按优先级排序
WishlistItem.recent       # 按创建时间倒序
```

### 常用方法
```ruby
item = WishlistItem.find(1)
item.set_high_priority!   # 设置为高优先级
item.set_low_priority!    # 设置为低优先级
```

---

## 数据库 ER 图（文本版）

```
User
  |
  |-- has_many --> Store
  |                  |
  |                  |-- has_many --> Product
  |                                      |
  |-- has_many --> Wishlist              |
                      |                   |
                      |-- has_many --> WishlistItem (belongs_to Product)
```

---

## 常用查询示例

### 查询用户的所有店铺和商品
```ruby
user = User.find(1)
user.stores.includes(:products).each do |store|
  puts "店铺：#{store.name}"
  store.products.each do |product|
    puts "  商品：#{product.name} - ¥#{product.price}"
  end
end
```

### 查询用户愿望清单中的所有商品
```ruby
user = User.find(1)
user.wishlists.includes(wishlist_items: :product).each do |wishlist|
  puts "清单：#{wishlist.name}"
  wishlist.wishlist_items.each do |item|
    puts "  #{item.product.name} - 优先级：#{item.priority}"
  end
end
```

### 查询某商品被多少人收藏
```ruby
product = Product.find(1)
count = product.wishlist_items.count
puts "该商品被 #{count} 人收藏"
```

---

下一章节将介绍控制器的实现和路由设计。
