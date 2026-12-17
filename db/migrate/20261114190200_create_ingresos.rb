class CreateIngresos < ActiveRecord::Migration[7.1]
  def change
    create_table :ingreso do |t|
      t.decimal :monto, precision: 12, scale: 2, null: false
      t.string :tipo, null: false
      t.date :fecha, null: false
      t.string :nombre

      t.timestamps
    end
  end
end
