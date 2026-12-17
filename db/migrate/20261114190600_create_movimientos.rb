class CreateMovimientos < ActiveRecord::Migration[7.1]
  def change
    create_table :movimiento do |t|
      t.references :sobre_origen, null: false, foreign_key: { to_table: :sobre }
      t.references :sobre_destino, null: false, foreign_key: { to_table: :sobre }
      t.decimal :monto, precision: 12, scale: 2, null: false
      t.date :fecha, null: false

      t.timestamps
    end
  end
end
