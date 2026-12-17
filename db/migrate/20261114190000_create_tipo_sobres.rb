class CreateTipoSobres < ActiveRecord::Migration[7.1]
  def change
    create_table :tipo_sobre do |t|
      t.string :nombre, null: false

      t.timestamps
    end
  end
end
