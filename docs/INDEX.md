# 📚 文档索引

欢迎来到 Rails 店铺系统学习项目！本索引将帮助你快速找到所需文档。

## 🎯 快速开始

如果你是第一次接触本项目，建议按以下顺序阅读：

1. **[主 README](../README.md)** - 项目总览和快速开始
2. **[项目使用指南](./06_usage_guide.md)** - 详细的操作说明
3. 根据需要阅读具体模块文档

---

## 📖 文档列表

### 基础设置

| 文档 | 描述 | 关键内容 |
|------|------|----------|
| [01_project_setup.md](./01_project_setup.md) | 项目搭建与部署 | 环境准备、数据库创建、生产部署 |
| [06_usage_guide.md](./06_usage_guide.md) | 完整使用指南 | 安装步骤、功能使用、常见问题 |

### 核心功能

| 文档 | 描述 | 关键内容 |
|------|------|----------|
| [02_authentication.md](./02_authentication.md) | 用户认证系统 | 注册、登录、会话管理、密码加密 |
| [03_wishlist.md](./03_wishlist.md) | 愿望清单功能 | 创建清单、添加商品、优先级管理 |

### 技术文档

| 文档 | 描述 | 关键内容 |
|------|------|----------|
| [04_api_documentation.md](./04_api_documentation.md) | API 接口文档 | RESTful API、请求/响应格式、测试方法 |
| [05_models_guide.md](./05_models_guide.md) | 数据模型详解 | 模型设计、关联关系、常用方法 |

---

## 🔍 按主题查找

### 想要了解数据库设计？
→ 阅读 [数据模型详解](./05_models_guide.md)

### 想要实现用户登录？
→ 阅读 [用户认证系统](./02_authentication.md)

### 想要创建店铺功能？
→ 阅读 [项目搭建与部署](./01_project_setup.md)

### 想要调用 API 接口？
→ 阅读 [API 接口文档](./04_api_documentation.md)

### 想要添加愿望清单？
→ 阅读 [愿望清单功能](./03_wishlist.md)

### 想要运行和测试项目？
→ 阅读 [完整使用指南](./06_usage_guide.md)

---

## 📚 官方参考资源

本项目基于以下 Rails 官方文档编写：

1. **[Getting Started - Deploying to Production](https://guides.rubyonrails.org/getting_started.html#deploying-to-production)**
   - 涵盖：Rails 基础、店铺创建、生产环境部署

2. **[Sign Up and Settings](https://guides.rubyonrails.org/sign_up_and_settings.html)**
   - 涵盖：用户注册、认证、测试策略

3. **[Wishlists Guide](https://guides.rubyonrails.org/wishlists.html)**
   - 涵盖：愿望清单模块设计与实现

4. **[Rails API Documentation](https://api.rubyonrails.org/)**
   - Rails 框架完整 API 参考

---

## 🎓 学习路径建议

### 初学者路径（第 1 周）
1. 阅读主 README，了解项目结构
2. 按照 [使用指南](./06_usage_guide.md) 搭建本地环境
3. 学习 [数据模型](./05_models_guide.md)，理解数据库设计
4. 在 Rails Console 中尝试创建数据

### 中级路径（第 2 周）
1. 学习 [用户认证](./02_authentication.md)，实现登录功能
2. 学习 [项目搭建](./01_project_setup.md)，创建店铺模块
3. 学习 [愿望清单](./03_wishlist.md)，添加收藏功能
4. 编写测试用例验证功能

### 进阶路径（第 3 周）
1. 学习 [API 文档](./04_api_documentation.md)，调用 JSON 接口
2. 尝试扩展功能（如订单、支付、评论）
3. 优化性能（添加缓存、索引）
4. 部署到生产环境

---

## 🛠 代码示例位置

| 功能 | 代码位置 |
|------|----------|
| 用户模型 | `app/models/user.rb` |
| 店铺控制器 | `app/controllers/stores_controller.rb` |
| 愿望清单视图 | `app/views/wishlists/` |
| API 控制器 | `app/controllers/api/v1/` |
| 数据库迁移 | `db/migrate/` |
| 测试用例 | `spec/models/` |

---

## ❓ 常见问题快速链接

- **如何安装依赖？** → [使用指南 - 环境搭建](./06_usage_guide.md#一环境搭建)
- **如何创建用户？** → [用户认证 - 注册功能](./02_authentication.md#2-注册功能)
- **如何添加商品？** → [使用指南 - 商品管理](./06_usage_guide.md#商品管理)
- **API 返回 404？** → [API 文档 - 常见状态码](./04_api_documentation.md#7-常见-http-状态码)
- **数据库错误？** → [使用指南 - 常见问题](./06_usage_guide.md#七常见问题)

---

## 📞 获取帮助

- 查看各文档的详细说明
- 阅读代码中的中文注释
- 在 Rails Console 中测试代码
- 查阅 [Rails 官方指南](https://guides.rubyonrails.org/)

---

## 🎉 开始你的学习之旅吧！

建议从 **[完整使用指南](./06_usage_guide.md)** 开始，它包含了项目的完整使用说明。

祝学习顺利！💪
