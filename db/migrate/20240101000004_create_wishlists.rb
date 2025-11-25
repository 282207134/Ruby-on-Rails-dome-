# 创建愿望清单表
# 一个用户可以有多个愿望清单
class CreateWishlists < ActiveRecord::Migration[7.1]
  def change
    create_table :wishlists do |t|
      t.string :name, null: false
      t.text :description
      t.references :user, null: false, foreign_key: true
      
      t.timestamps
    end

    add_index :wishlists, :name
  end
end
