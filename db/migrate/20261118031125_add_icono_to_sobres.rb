class AddIconoToSobres < ActiveRecord::Migration[8.1]
  def change
    add_column :sobre, :icono, :string, default: 'House'
  end
end
