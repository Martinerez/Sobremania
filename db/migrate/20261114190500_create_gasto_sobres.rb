class CreateGastoSobres < ActiveRecord::Migration[7.1]
  def change
    create_table :gasto_sobre do |t|
      t.references :gasto, null: false, foreign_key: { to_table: :gasto }
      t.references :sobre, null: false, foreign_key: { to_table: :sobre }
      t.decimal :monto, precision: 12, scale: 2, null: false

      t.timestamps
    end
  end
end
