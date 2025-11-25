# 创建商品表
# 商品属于某个店铺
class CreateProducts < ActiveRecord::Migration[7.1]
  def change
    create_table :products do |t|
      t.string :name, null: false
      t.text :description
      t.decimal :price, precision: 10, scale: 2, null: false
      t.integer :stock, default: 0
      t.string :status, default: 'available'
      t.references :store, null: false, foreign_key: true
      
      t.timestamps
    end

    add_index :products, :status
    add_index :products, :price
  end
end
