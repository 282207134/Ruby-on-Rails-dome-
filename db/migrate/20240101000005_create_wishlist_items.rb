# 创建愿望清单项目表
# 记录愿望清单中的商品，一个愿望清单可以包含多个商品
class CreateWishlistItems < ActiveRecord::Migration[7.1]
  def change
    create_table :wishlist_items do |t|
      t.references :wishlist, null: false, foreign_key: true
      t.references :product, null: false, foreign_key: true
      t.text :note
      t.integer :priority, default: 0
      
      t.timestamps
    end

    # 确保同一个商品在一个愿望清单中只能出现一次
    add_index :wishlist_items, [:wishlist_id, :product_id], unique: true
  end
end
