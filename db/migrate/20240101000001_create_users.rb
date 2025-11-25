# 创建用户表
# 用于存储用户的基本信息和认证数据
class CreateUsers < ActiveRecord::Migration[7.1]
  def change
    create_table :users do |t|
      t.string :email, null: false, index: { unique: true }
      t.string :password_digest, null: false
      t.string :username, null: false
      t.string :phone
      t.text :address
      
      t.timestamps
    end

    add_index :users, :username
  end
end
