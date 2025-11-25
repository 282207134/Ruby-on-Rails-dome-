# 文档 03：愿望清单功能设计

> 参考文档：[Rails Wishlists Guide](https://guides.rubyonrails.org/wishlists.html)

本章节介绍如何实现用户愿望清单功能，包括数据模型、控制器、视图以及 API 接口。

## 1. 数据库迁移

```ruby
class CreateWishlists < ActiveRecord::Migration[7.1]
  def change
    create_table :wishlists do |t|
      t.string :name, null: false
      t.text :description
      t.references :user, null: false, foreign_key: true
      t.timestamps
    end
  end
end
```

```ruby
class CreateWishlistItems < ActiveRecord::Migration[7.1]
  def change
    create_table :wishlist_items do |t|
      t.references :wishlist, null: false, foreign_key: true
      t.references :product, null: false, foreign_key: true
      t.text :note
      t.integer :priority, default: 0
      t.timestamps
    end

    add_index :wishlist_items, [:wishlist_id, :product_id], unique: true
  end
end
```

## 2. 模型设计

```ruby
class Wishlist < ApplicationRecord
  belongs_to :user
  has_many :wishlist_items, dependent: :destroy
  has_many :products, through: :wishlist_items

  validates :name, presence: true

  def add_product(product, note: nil, priority: 0)
    wishlist_items.create!(product: product, note: note, priority: priority)
  end
end
```

```ruby
class WishlistItem < ApplicationRecord
  belongs_to :wishlist
  belongs_to :product

  validates :product_id, uniqueness: { scope: :wishlist_id }
  validates :priority, numericality: { only_integer: true }
end
```

## 3. 控制器

```ruby
class WishlistsController < ApplicationController
  before_action :require_login
  before_action :set_wishlist, only: %i[show edit update destroy]

  def index
    @wishlists = current_user.wishlists
  end

  def show
    @wishlist_items = @wishlist.wishlist_items.includes(:product)
  end

  def create
    @wishlist = current_user.wishlists.build(wishlist_params)
    if @wishlist.save
      redirect_to @wishlist, notice: '愿望清单创建成功'
    else
      render :new
    end
  end

  private
  def set_wishlist
    @wishlist = current_user.wishlists.find(params[:id])
  end

  def wishlist_params
    params.require(:wishlist).permit(:name, :description)
  end
end
```

### WishlistItemsController
```ruby
class WishlistItemsController < ApplicationController
  before_action :require_login
  before_action :set_wishlist

  def create
    product = Product.find(params[:product_id])
    @wishlist_item = @wishlist.wishlist_items.build(product: product, note: params[:note], priority: params[:priority])

    if @wishlist_item.save
      redirect_to @wishlist, notice: '已添加到愿望清单'
    else
      redirect_to @wishlist, alert: @wishlist_item.errors.full_messages.to_sentence
    end
  end

  def destroy
    @wishlist_item = @wishlist.wishlist_items.find(params[:id])
    @wishlist_item.destroy
    redirect_to @wishlist, notice: '已从愿望清单移除'
  end

  private
  def set_wishlist
    @wishlist = current_user.wishlists.find(params[:wishlist_id])
  end
end
```

## 4. 路由配置

```ruby
resources :wishlists do
  resources :wishlist_items, only: %i[create destroy]
end
```

## 5. 视图示例

### 愿望清单列表
```erb
<h1>我的愿望清单</h1>
<%= link_to '新建清单', new_wishlist_path %>

<% @wishlists.each do |wishlist| %>
  <div>
    <h3><%= link_to wishlist.name, wishlist %></h3>
    <p><%= wishlist.description %></p>
  </div>
<% end %>
```

### 清单详情
```erb
<h1><%= @wishlist.name %></h1>
<p><%= @wishlist.description %></p>

<h2>商品列表</h2>
<% @wishlist_items.each do |item| %>
  <div>
    <strong><%= item.product.name %></strong>
    <span>优先级：<%= item.priority %></span>
    <p>备注：<%= item.note %></p>
    <%= link_to '移除', wishlist_wishlist_item_path(@wishlist, item), method: :delete %>
  </div>
<% end %>
```

## 6. API 接口

### 获取愿望清单
```
GET /api/v1/wishlists?user_id=1
```

### 创建愿望清单
```
POST /api/v1/wishlists
{
  "user_id": 1,
  "wishlist": {
    "name": "黑五好物",
    "description": "黑五折扣必买清单"
  }
}
```

### 删除愿望清单
```
DELETE /api/v1/wishlists/:id?user_id=1
```

## 7. 测试建议

- 为 `Wishlist` 和 `WishlistItem` 编写模型测试，确保验证规则通过
- 编写请求测试，确保 CRUD 接口返回正确数据
- 添加系统测试，模拟用户在浏览器中操作愿望清单

---

下一章节介绍 API 设计与文档。
