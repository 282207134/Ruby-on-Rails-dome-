# 文档 02：用户注册与认证系统

> 参考文档：[Rails Sign Up and Settings](https://guides.rubyonrails.org/sign_up_and_settings.html)

本章节将实现完整的用户注册、登录、登出功能，以及会话管理的最佳实践。

## 1. 用户模型设计

### 数据库字段
```ruby
# db/migrate/xxxx_create_users.rb
class CreateUsers < ActiveRecord::Migration[7.1]
  def change
    create_table :users do |t|
      t.string :email, null: false
      t.string :password_digest, null: false
      t.string :username, null: false
      t.string :phone
      t.text :address
      
      t.timestamps
    end

    add_index :users, :email, unique: true
  end
end
```

### User 模型代码
```ruby
class User < ApplicationRecord
  has_secure_password
  
  validates :email, presence: true, uniqueness: true
  validates :username, presence: true
  validates :password, length: { minimum: 6 }
end
```

## 2. 注册功能

### 路由配置
```ruby
resource :registration, only: %i[new create]
```

### 控制器 - RegistrationsController
```ruby
class RegistrationsController < ApplicationController
  def new
    @user = User.new
  end

  def create
    @user = User.new(user_params)
    if @user.save
      log_in(@user)
      redirect_to root_path, notice: '注册成功'
    else
      render :new
    end
  end

  private

  def user_params
    params.require(:user).permit(:email, :username, :password, :password_confirmation)
  end
end
```

### 注册表单（View）
```erb
<!-- app/views/registrations/new.html.erb -->
<h1>注册新用户</h1>

<%= form_with model: @user, url: registration_path do |f| %>
  <div>
    <%= f.label :email, "邮箱" %>
    <%= f.email_field :email, required: true %>
  </div>

  <div>
    <%= f.label :username, "用户名" %>
    <%= f.text_field :username, required: true %>
  </div>

  <div>
    <%= f.label :password, "密码" %>
    <%= f.password_field :password, required: true %>
  </div>

  <div>
    <%= f.label :password_confirmation, "确认密码" %>
    <%= f.password_field :password_confirmation, required: true %>
  </div>

  <%= f.submit "注册" %>
<% end %>
```

## 3. 登录功能

### 路由配置
```ruby
resource :session, only: %i[new create destroy]
```

### 控制器 - SessionsController
```ruby
class SessionsController < ApplicationController
  def new; end

  def create
    user = User.find_by(email: params[:email])
    
    if user&.authenticate(params[:password])
      log_in(user)
      redirect_to root_path, notice: '登录成功'
    else
      flash.now[:alert] = '邮箱或密码不正确'
      render :new
    end
  end

  def destroy
    log_out
    redirect_to root_path, notice: '已退出登录'
  end
end
```

### 登录表单
```erb
<!-- app/views/sessions/new.html.erb -->
<h1>用户登录</h1>

<%= form_with url: session_path do |f| %>
  <div>
    <%= label_tag :email, "邮箱" %>
    <%= email_field_tag :email, nil, required: true %>
  </div>

  <div>
    <%= label_tag :password, "密码" %>
    <%= password_field_tag :password, nil, required: true %>
  </div>

  <%= submit_tag "登录" %>
<% end %>
```

## 4. 会话管理

### ApplicationController 辅助方法
```ruby
class ApplicationController < ActionController::Base
  helper_method :current_user, :logged_in?

  private

  def current_user
    @current_user ||= User.find_by(id: session[:user_id])
  end

  def logged_in?
    current_user.present?
  end

  def require_login
    redirect_to new_session_path, alert: '请先登录' unless logged_in?
  end

  def log_in(user)
    session[:user_id] = user.id
  end

  def log_out
    session[:user_id] = nil
  end
end
```

## 5. 测试用户认证

### 使用 RSpec 测试
```ruby
require 'rails_helper'

RSpec.describe User, type: :model do
  it '需要正确的邮箱格式' do
    user = User.new(email: 'invalid_email', password: '123456')
    expect(user).not_to be_valid
  end

  it '密码长度至少为 6 位' do
    user = User.new(email: 'test@example.com', password: '123')
    expect(user).not_to be_valid
  end

  it '能够成功注册用户' do
    user = User.create(email: 'test@example.com', username: 'tester', password: '123456')
    expect(user).to be_valid
  end
end
```

## 6. 密码加密原理

Rails 使用 `bcrypt` gem 对密码进行加密，通过 `has_secure_password` 方法自动处理：

1. 用户输入的明文密码不会存储在数据库
2. 使用单向 hash 加密成 `password_digest`
3. 登录时比对加密结果而非明文

## 7. 实用技巧

- 使用 `session[:user_id]` 存储当前用户 ID
- 使用 `before_action :require_login` 保护需要登录的页面
- 在视图中使用 `current_user` 判断登录状态
- 使用 flash 消息提示用户操作结果

---

下一章节将介绍愿望清单功能的实现。
