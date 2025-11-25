# 所有模型基类
# Rails 中 ActiveRecord 模型默认继承自该类
class ApplicationRecord < ActiveRecord::Base
  primary_abstract_class
end
