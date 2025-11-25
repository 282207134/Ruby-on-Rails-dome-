# Rails 店铺项目（学习版）

本仓库包含一个面向初学者的 Rails 店铺管理示例项目，覆盖以下核心功能：

- 店铺创建与部署流程
- 用户注册、登录与测试策略
- 愿望清单模块（Wishlists）
- RESTful API 接口

项目参考以下官方文档：

1. [创建店铺 - Deploying to Production](https://guides.rubyonrails.org/getting_started.html#deploying-to-production)
2. [注册和测试 - Sign Up and Settings](https://guides.rubyonrails.org/sign_up_and_settings.html)
3. [用户愿望清单 - Wishlists](https://guides.rubyonrails.org/wishlists.html)
4. [官方 API 文档](https://api.rubyonrails.org/)

## 项目结构

```
.
├── app/                # Rails 核心代码（控制器、模型、视图）
├── config/             # 配置（路由、数据库等）
├── db/                 # 数据库迁移与结构
├── docs/               # 中文文档，按模块拆分
├── spec/               # 测试样例（可扩展）
├── Gemfile             # 项目依赖
└── README.md           # 当前文档
```

## 如何使用

1. 安装 Ruby 3.2 与 Rails 7.1
2. 克隆项目并安装依赖：
   ```bash
   bundle install
   ```
3. 初始化数据库：
   ```bash
   rails db:create db:migrate db:seed
   ```
4. 启动服务器：
   ```bash
   rails server
   ```
5. 打开浏览器访问：http://localhost:3000

> 如果尚未安装 Rails，可根据 `docs/01_project_setup.md` 中的指导进行环境搭建。

## 文档入口

所有中文文档均位于 `docs/` 目录：

| 文档 | 说明 |
|------|------|
| [01_project_setup](./docs/01_project_setup.md) | 创建店铺与部署流程 |
| [02_authentication](./docs/02_authentication.md) | 注册、登录与测试策略 |
| [03_wishlist](./docs/03_wishlist.md) | 愿望清单模块设计 |
| [04_api_documentation](./docs/04_api_documentation.md) | API 接口说明 |
| [docs/README.md](./docs/README.md) | 文档索引与学习路径 |

## 学习建议

1. 先通读 `docs/README.md` 了解总体功能
2. 按顺序阅读各模块文档，结合源代码理解实现细节
3. 根据文档运行命令练习实际操作
4. 尝试扩展功能，如优惠券、订单或库存分析

## 贡献

欢迎提交 Issue / PR，完善文档或功能。