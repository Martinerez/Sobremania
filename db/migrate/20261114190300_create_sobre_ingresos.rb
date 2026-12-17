class CreateSobreIngresos < ActiveRecord::Migration[7.1]
  def change
    create_table :sobre_ingreso do |t|
      t.references :ingreso, null: false, foreign_key: { to_table: :ingreso }
      t.references :sobre, null: false, foreign_key: { to_table: :sobre }
      t.decimal :monto, precision: 12, scale: 2, null: false

      t.timestamps
    end
  end
end
