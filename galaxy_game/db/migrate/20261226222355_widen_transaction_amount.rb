class WidenTransactionAmount < ActiveRecord::Migration[8.1]
  def up
    change_column :transactions, :amount, :decimal, precision: 20, scale: 8, null: false
  end

  def down
    change_column :transactions, :amount, :decimal, precision: 15, scale: 8, null: false
  end
end
