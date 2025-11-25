# 文档 01：项目搭建指南（创建店铺模块）

> 参考文档：[Rails Getting Started - Deploying to Production](https://guides.rubyonrails.org/getting_started.html#deploying-to-production)

本章节以“创建店铺”为主线，介绍如何搭建 Rails 环境、初始化项目、设计店铺模块并部署到生产环境。

## 1. 环境准备

### 必备工具
- Ruby 3.2.0
- Rails 7.1
- Node.js / Yarn（如使用前端打包工具）
- SQLite 或 PostgreSQL 数据库

### 安装步骤
```bash
# 安装 Rails
gem install rails -v 7.1.0

# 初始化项目
rails new store_app -d sqlite3
cd store_app
```

## 2. 创建数据库结构

```bash
# 创建用户模型
rails generate model User email:string username:string password_digest:string

# 创建店铺模型
rails generate model Store name:string description:text status:string user:references

# 运行迁移
rails db:migrate
```

## 3. 创建店铺控制器

```bash
rails generate controller Stores index show new create edit update destroy
```

## 4. 模型与关联

```ruby
class User < ApplicationRecord
  has_secure_password
  has_many :stores, dependent: :destroy
end

class Store < ApplicationRecord
  belongs_to :user
  enum status: { draft: "draft", published: "published", archived: "archived" }
end
```

## 5. 路由

```ruby
Rails.application.routes.draw do
  root "stores#index"
  resources :stores
end
```

## 6. 部署建议

1. 配置生产数据库（如 PostgreSQL）
2. 使用 `rails assets:precompile` 生成静态资源
3. 使用 Puma + Nginx 或 Heroku 进行部署
4. 设置环境变量以保护密钥

## 7. 店铺发布流程

1. 在后台创建店铺记录
2. 进入“店铺详情页”确认信息
3. 切换状态为 `published`
4. 检查生产环境访问情况

## 8. 关键命令

```bash
rails server
rails db:migrate RAILS_ENV=production
rails assets:precompile
```

---

下一章节将介绍用户注册、登录与测试策略。
