# 文档 04：API 接口文档

> 参考文档：[Rails API Documentation](https://api.rubyonrails.org/)

本项目提供 RESTful JSON API，供前端或移动端调用。

## 1. API 概览

### 基础 URL
```
http://localhost:3000/api/v1
```

### 通用响应格式

#### 成功响应
```json
{
  "id": 1,
  "name": "示例店铺",
  "status": "published"
}
```

#### 错误响应
```json
{
  "error": "Record not found"
}
```

## 2. 店铺 API

### 获取所有店铺
```
GET /api/v1/stores
```

**响应示例：**
```json
[
  {
    "id": 1,
    "name": "极客科技店",
    "description": "专注于科技产品",
    "status": "published",
    "user": {
      "username": "geek123"
    }
  }
]
```

### 获取单个店铺详情
```
GET /api/v1/stores/:id
```

**响应示例：**
```json
{
  "id": 1,
  "name": "极客科技店",
  "description": "专注于科技产品",
  "status": "published",
  "user": {
    "username": "geek123"
  },
  "products": [
    {
      "id": 1,
      "name": "智能手表",
      "price": "999.00",
      "stock": 50
    }
  ]
}
```

## 3. 愿望清单 API

### 获取用户愿望清单
```
GET /api/v1/wishlists?user_id=1
```

**响应示例：**
```json
[
  {
    "id": 1,
    "name": "618 购物清单",
    "description": "618 优惠好物",
    "products": [
      {
        "id": 1,
        "name": "智能手表",
        "price": "999.00"
      }
    ]
  }
]
```

### 创建愿望清单
```
POST /api/v1/wishlists
Content-Type: application/json
```

**请求体：**
```json
{
  "user_id": 1,
  "wishlist": {
    "name": "黑五清单",
    "description": "黑五好物"
  }
}
```

**响应：**
```json
{
  "id": 2,
  "name": "黑五清单",
  "description": "黑五好物",
  "user_id": 1,
  "created_at": "2024-01-01T10:00:00Z"
}
```

### 删除愿望清单
```
DELETE /api/v1/wishlists/:id?user_id=1
```

**响应：**
```json
{
  "message": "愿望清单已删除"
}
```

## 4. 使用 cURL 测试

### 获取店铺列表
```bash
curl http://localhost:3000/api/v1/stores
```

### 创建愿望清单
```bash
curl -X POST http://localhost:3000/api/v1/wishlists \
  -H "Content-Type: application/json" \
  -d '{
    "user_id": 1,
    "wishlist": {
      "name": "我的清单",
      "description": "测试"
    }
  }'
```

## 5. 使用 Postman 测试

1. 创建新请求
2. 设置请求类型（GET、POST、DELETE）
3. 输入完整 URL
4. 对于 POST 请求，在 Body 中选择 `raw` + `JSON`
5. 发送请求并查看响应

## 6. API 认证（可选扩展）

对于需要认证的 API，可以使用以下方式：

### Token 认证
```ruby
class Api::V1::BaseController < ActionController::API
  before_action :authenticate_token

  private

  def authenticate_token
    token = request.headers['Authorization']
    @current_user = User.find_by_token(token)
    render json: { error: '未授权' }, status: :unauthorized unless @current_user
  end
end
```

**请求示例：**
```bash
curl -H "Authorization: your_token_here" \
  http://localhost:3000/api/v1/wishlists
```

## 7. 常见 HTTP 状态码

| 状态码 | 含义 | 说明 |
|--------|------|------|
| 200 | OK | 请求成功 |
| 201 | Created | 创建成功 |
| 400 | Bad Request | 请求参数错误 |
| 401 | Unauthorized | 未授权 |
| 404 | Not Found | 资源不存在 |
| 422 | Unprocessable Entity | 验证失败 |
| 500 | Internal Server Error | 服务器错误 |

## 8. 错误处理

API 控制器统一捕获错误并返回 JSON：

```ruby
rescue_from ActiveRecord::RecordNotFound do |error|
  render json: { error: error.message }, status: :not_found
end
```

## 9. 分页与过滤（可选扩展）

### 分页
```
GET /api/v1/stores?page=1&per_page=10
```

### 过滤
```
GET /api/v1/stores?status=published
```

---

下一章节介绍项目的部署方法。
