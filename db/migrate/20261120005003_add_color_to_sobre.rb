class AddColorToSobre < ActiveRecord::Migration[8.1]
  def change
    add_column :sobre, :color, :string, default: "#1d8cf8", null: false
  end
end