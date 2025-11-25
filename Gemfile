source 'https://rubygems.org'
git_source(:github) { |repo| "https://github.com/#{repo}.git" }

ruby '3.2.0'

# Rails核心框架
gem 'rails', '~> 7.1.0'

# 数据库
gem 'sqlite3', '~> 1.4'

# Web服务器
gem 'puma', '~> 6.0'

# 资产管道
gem 'sprockets-rails'
gem 'importmap-rails'
gem 'turbo-rails'
gem 'stimulus-rails'

# JSON API构建
gem 'jbuilder'

# 用户认证
gem 'bcrypt', '~> 3.1.7'
gem 'devise', '~> 4.9'

# 分页
gem 'kaminari', '~> 1.2'

# 环境变量管理
gem 'dotenv-rails', groups: [:development, :test]

# 减少启动时间
gem 'bootsnap', require: false

group :development, :test do
  # 调试工具
  gem 'debug', platforms: %i[ mri mingw x64_mingw ]
  gem 'rspec-rails', '~> 6.0'
  gem 'factory_bot_rails', '~> 6.2'
  gem 'faker', '~> 3.2'
end

group :development do
  # 开发Web控制台
  gem 'web-console'
  
  # 代码质量检查
  gem 'rubocop', require: false
  gem 'rubocop-rails', require: false
end

group :test do
  # 测试工具
  gem 'capybara'
  gem 'selenium-webdriver'
  gem 'shoulda-matchers', '~> 5.0'
end
