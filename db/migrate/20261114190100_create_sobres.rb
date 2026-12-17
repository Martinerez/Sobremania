class CreateSobres < ActiveRecord::Migration[7.1]
  def change
    create_table :sobre do |t|
      t.references :tipo_sobre, null: false, foreign_key: { to_table: :tipo_sobre }
      t.string :nombre, null: false
      t.decimal :porcentaje, precision: 5, scale: 2, null: false
      t.decimal :objetivo, precision: 12, scale: 2

      t.timestamps
    end
  end
end
