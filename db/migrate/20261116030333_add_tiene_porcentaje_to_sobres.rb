class AddTienePorcentajeToSobres < ActiveRecord::Migration[8.1]
  def change
    add_column :sobre, :tiene_porcentaje, :boolean, default: true, null: false
  end
end
