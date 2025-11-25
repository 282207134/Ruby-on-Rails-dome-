# 创建店铺表
# 店铺与用户关联，一个用户可以创建多个店铺
class CreateStores < ActiveRecord::Migration[7.1]
  def change
    create_table :stores do |t|
      t.string :name, null: false
      t.text :description
      t.string :status, default: 'draft'
      t.references :user, null: false, foreign_key: true
      
      t.timestamps
    end

    add_index :stores, :status
  end
end
