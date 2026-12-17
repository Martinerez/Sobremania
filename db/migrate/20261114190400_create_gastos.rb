class CreateGastos < ActiveRecord::Migration[7.1]
  def change
    create_table :gasto do |t|
      t.string :nombre, null: false
      t.decimal :monto, precision: 12, scale: 2, null: false
      t.date :fecha, null: false

      t.timestamps
    end
  end
end
