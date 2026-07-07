class CreatePurchases < ActiveRecord::Migration[8.1]
  def change
    create_table :purchases do |t|
      t.string :product_name
      t.integer :price_cents
      t.string :sku
      t.string :transactional_id
      t.references :customer, null: false, foreign_key: true

      t.timestamps
    end
  end
end
