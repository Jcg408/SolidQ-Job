class AddLockVersionToPurchase < ActiveRecord::Migration[8.1]
  def change
    add_column :purchases, :lock_version, :integer, default: 0, null: false
  end
end
