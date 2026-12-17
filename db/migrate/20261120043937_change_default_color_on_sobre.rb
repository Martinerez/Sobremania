class ChangeDefaultColorOnSobre < ActiveRecord::Migration[8.1]
  def change
    change_column_default :sobre, :color, from: "#2563EB", to: "#1d8cf8"
  end
end