# 文档 06：项目使用指南

本文档将详细介绍如何在本地运行项目，以及如何使用各项功能。

## 一、环境搭建

### 1. 安装 Ruby
```bash
# 使用 rbenv 安装（推荐）
rbenv install 3.2.0
rbenv global 3.2.0

# 或使用 RVM
rvm install 3.2.0
rvm use 3.2.0 --default
```

### 2. 安装 Rails
```bash
gem install rails -v 7.1.0
```

### 3. 克隆项目
```bash
git clone <repository_url>
cd <project_directory>
```

### 4. 安装依赖
```bash
bundle install
```

### 5. 初始化数据库
```bash
# 创建数据库
rails db:create

# 运行迁移
rails db:migrate

# 加载测试数据
rails db:seed
```

### 6. 启动服务器
```bash
rails server
# 或者简写
rails s
```

访问 http://localhost:3000

---

## 二、功能使用说明

### 用户注册和登录

#### 1. 注册新用户
1. 访问 http://localhost:3000/registration/new
2. 填写以下信息：
   - 邮箱（必填）
   - 用户名（必填）
   - 密码（至少6位）
   - 确认密码
   - 手机号（可选）
   - 地址（可选）
3. 点击"注册"按钮
4. 注册成功后自动登录

#### 2. 用户登录
1. 访问 http://localhost:3000/session/new
2. 输入邮箱和密码
3. 点击"登录"按钮

#### 3. 退出登录
点击导航栏的"退出"按钮

---

### 店铺管理

#### 1. 创建店铺
1. 登录后访问首页
2. 点击"创建新店铺"
3. 填写店铺信息：
   - 店铺名称（必填）
   - 店铺描述
   - 状态（draft/published/archived）
4. 点击"创建"

#### 2. 查看店铺
- 首页列表显示所有已发布的店铺
- 点击店铺名称查看详情

#### 3. 编辑店铺
1. 进入自己的店铺详情页
2. 点击"编辑店铺"
3. 修改信息后保存

#### 4. 发布/归档店铺
- 在店铺详情页点击"发布店铺"或"归档店铺"

---

### 商品管理

#### 1. 添加商品
1. 进入店铺详情页
2. 点击"添加商品"
3. 填写商品信息：
   - 商品名称（必填）
   - 商品描述
   - 价格（必填）
   - 库存（必填）
   - 状态
4. 点击"创建"

#### 2. 编辑商品
1. 进入商品详情页
2. 点击"编辑"
3. 修改信息后保存

#### 3. 删除商品
在商品详情页点击"删除"并确认

---

### 愿望清单

#### 1. 创建愿望清单
1. 登录后访问 http://localhost:3000/wishlists
2. 点击"创建新清单"
3. 填写清单名称和描述
4. 点击"创建"

#### 2. 添加商品到清单
1. 浏览商品时，点击"添加到愿望清单"
2. 选择目标清单
3. 可选填写备注和优先级

#### 3. 查看愿望清单
1. 访问愿望清单列表页
2. 点击清单名称查看详情
3. 清单中会显示所有收藏的商品

#### 4. 移除商品
在愿望清单详情页，点击商品旁的"移除"按钮

---

## 三、Rails 控制台操作

### 1. 启动控制台
```bash
rails console
# 或简写
rails c
```

### 2. 常用操作

#### 创建用户
```ruby
user = User.create(
  email: 'test@example.com',
  username: 'testuser',
  password: '123456'
)
```

#### 创建店铺
```ruby
user = User.first
store = user.stores.create(
  name: '测试店铺',
  description: '这是一个测试店铺',
  status: 'published'
)
```

#### 创建商品
```ruby
store = Store.first
product = store.products.create(
  name: '测试商品',
  description: '商品描述',
  price: 99.99,
  stock: 100,
  status: 'available'
)
```

#### 创建愿望清单
```ruby
user = User.first
wishlist = user.wishlists.create(
  name: '我的收藏',
  description: '喜欢的商品'
)
```

#### 添加商品到愿望清单
```ruby
wishlist = Wishlist.first
product = Product.first
wishlist.add_product(product, note: '很喜欢', priority: 10)
```

---

## 四、API 调用示例

### 1. 获取所有店铺
```bash
curl http://localhost:3000/api/v1/stores
```

### 2. 获取单个店铺详情
```bash
curl http://localhost:3000/api/v1/stores/1
```

### 3. 获取用户愿望清单
```bash
curl "http://localhost:3000/api/v1/wishlists?user_id=1"
```

### 4. 创建愿望清单
```bash
curl -X POST http://localhost:3000/api/v1/wishlists \
  -H "Content-Type: application/json" \
  -d '{
    "user_id": 1,
    "wishlist": {
      "name": "新清单",
      "description": "我的收藏"
    }
  }'
```

### 5. 删除愿望清单
```bash
curl -X DELETE "http://localhost:3000/api/v1/wishlists/1?user_id=1"
```

---

## 五、数据库操作

### 1. 查看当前数据库结构
```bash
rails db:schema:dump
cat db/schema.rb
```

### 2. 创建新迁移
```bash
rails generate migration AddFieldToTable field:type
```

### 3. 运行迁移
```bash
rails db:migrate
```

### 4. 回滚迁移
```bash
# 回滚最后一次迁移
rails db:rollback

# 回滚多次
rails db:rollback STEP=3
```

### 5. 重置数据库
```bash
rails db:reset  # 等同于 db:drop + db:create + db:migrate + db:seed
```

### 6. 查看迁移状态
```bash
rails db:migrate:status
```

---

## 六、测试

### 1. 运行所有测试
```bash
rspec
```

### 2. 运行特定测试文件
```bash
rspec spec/models/user_spec.rb
```

### 3. 运行特定测试用例
```bash
rspec spec/models/user_spec.rb:10
```

---

## 七、常见问题

### 1. 数据库被锁定
```bash
# 停止所有 Rails 进程
pkill -9 -f rails

# 重启服务器
rails s
```

### 2. 依赖安装失败
```bash
# 清除缓存
bundle clean --force

# 重新安装
bundle install
```

### 3. 路由错误
```bash
# 查看所有路由
rails routes

# 查看特定路由
rails routes | grep stores
```

### 4. 查看日志
```bash
# 开发环境日志
tail -f log/development.log

# 测试环境日志
tail -f log/test.log
```

---

## 八、开发建议

### 1. 代码风格
- 遵循 Ruby Style Guide
- 使用 Rubocop 进行代码检查
```bash
rubocop
```

### 2. 调试技巧
- 使用 `binding.pry` 或 `debugger` 设置断点
- 使用 `rails console` 测试代码
- 查看日志文件 `log/development.log`

### 3. 性能优化
- 使用 `includes` 预加载关联数据，避免 N+1 查询
- 为常用查询字段添加索引
- 使用缓存减少数据库查询

### 4. 安全建议
- 始终使用强参数（Strong Parameters）
- 密码使用 bcrypt 加密
- 使用 CSRF 保护
- 对用户输入进行验证和过滤

---

## 九、部署到生产环境

### 1. 使用 Heroku 部署
```bash
# 安装 Heroku CLI
brew install heroku/brew/heroku

# 登录
heroku login

# 创建应用
heroku create myapp

# 部署
git push heroku main

# 运行迁移
heroku run rails db:migrate

# 加载数据
heroku run rails db:seed
```

### 2. 环境变量配置
```bash
# 设置密钥
heroku config:set SECRET_KEY_BASE=your_secret_key

# 查看配置
heroku config
```

---

## 十、学习资源

### 官方文档
- [Rails Guides](https://guides.rubyonrails.org/)
- [Rails API](https://api.rubyonrails.org/)
- [Ruby Documentation](https://ruby-doc.org/)

### 推荐阅读
- 《Rails Tutorial》by Michael Hartl
- 《The Rails Way》by Obie Fernandez
- 《Practical Object-Oriented Design in Ruby》by Sandi Metz

### 社区资源
- [Stack Overflow](https://stackoverflow.com/questions/tagged/ruby-on-rails)
- [Ruby China](https://ruby-china.org/)
- [RailsCasts](http://railscasts.com/)

---

祝你学习愉快！有问题欢迎提 Issue 交流。
