require_relative "boot"

require "rails"
require "active_model/railtie"
require "active_record/railtie"
require "action_controller/railtie"
require "action_view/railtie"

# 应用程序配置
Bundler.require(*Rails.groups)

module StoreApp
  class Application < Rails::Application
    # Rails 应用程序初始化配置
    config.load_defaults 7.1

    # 设置时区为北京时间
    config.time_zone = 'Beijing'

    # 设置 I18n 默认语言为中文
    config.i18n.default_locale = :zh_CN

    # API 模式配置
    config.api_only = false

    # 自动加载路径
    config.autoload_paths += %W(#{config.root}/app)
  end
end
