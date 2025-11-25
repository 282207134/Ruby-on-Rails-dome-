# Rails 店铺系统 - 完整学习项目

## 项目简介

这是一个基于 Ruby on Rails 7.1 的完整电商店铺系统学习项目，包含以下核心功能：

- 用户注册与认证系统
- 店铺创建与管理
- 商品管理系统
- 用户愿望清单功能
- RESTful API 接口

## 技术栈

- **Ruby**: 3.2.0
- **Rails**: 7.1.0
- **数据库**: SQLite3（开发环境）
- **认证**: bcrypt
- **测试**: RSpec

## 目录结构

```
.
├── app/
│   ├── controllers/      # 控制器目录
│   │   ├── api/         # API控制器
│   │   ├── stores_controller.rb
│   │   ├── products_controller.rb
│   │   ├── wishlists_controller.rb
│   │   └── ...
│   ├── models/          # 数据模型
│   │   ├── user.rb
│   │   ├── store.rb
│   │   ├── product.rb
│   │   └── wishlist.rb
│   └── views/           # 视图模板
├── config/              # 配置文件
│   ├── routes.rb        # 路由配置
│   └── database.yml     # 数据库配置
├── db/                  # 数据库文件
│   ├── migrate/         # 数据库迁移
│   └── schema.rb        # 数据库结构
├── docs/                # 文档目录
└── spec/                # 测试文件

```

## 快速开始

### 1. 环境要求

- Ruby 3.2.0 或更高版本
- Rails 7.1.0 或更高版本
- SQLite3

### 2. 安装依赖

```bash
bundle install
```

### 3. 创建数据库

```bash
rails db:create
rails db:migrate
```

### 4. 启动服务器

```bash
rails server
```

访问 http://localhost:3000

## 文档导航

> 💡 **推荐阅读顺序**：先查看 [文档索引](./INDEX.md) 获取完整导航

- **[📑 文档索引](./INDEX.md)** - 完整的文档导航和学习路径
- **[01 项目搭建](./01_project_setup.md)** - 环境准备与店铺创建
- **[02 用户认证](./02_authentication.md)** - 注册、登录与测试
- **[03 愿望清单](./03_wishlist.md)** - 愿望清单功能实现
- **[04 API 文档](./04_api_documentation.md)** - RESTful API 接口
- **[05 模型详解](./05_models_guide.md)** - 数据模型与关联
- **[06 使用指南](./06_usage_guide.md)** - 完整操作手册

## 主要功能

### 用户系统
- 用户注册
- 用户登录/登出
- 密码加密存储

### 店铺管理
- 创建店铺
- 编辑店铺信息
- 发布/归档店铺

### 商品管理
- 添加商品
- 编辑商品信息
- 库存管理
- 商品状态控制

### 愿望清单
- 创建多个愿望清单
- 添加商品到清单
- 设置优先级
- 添加备注

## 学习建议

1. 先阅读 [数据模型文档](./MODELS.md) 了解数据结构
2. 学习 [控制器文档](./CONTROLLERS.md) 理解业务逻辑
3. 参考 [API 文档](./API.md) 进行接口调用
4. 查看实际代码并运行测试

## 常用命令

```bash
# 创建新的迁移文件
rails generate migration MigrationName

# 运行迁移
rails db:migrate

# 回滚迁移
rails db:rollback

# 启动 Rails 控制台
rails console

# 运行测试
rspec

# 查看路由
rails routes
```

## 贡献

欢迎提交 Issue 和 Pull Request！

## 许可证

MIT License
