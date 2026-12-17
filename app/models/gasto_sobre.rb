class GastoSobre < ApplicationRecord
  self.table_name = "gasto_sobre"

  belongs_to :gasto, class_name: "Gasto", foreign_key: :gasto_id
  belongs_to :sobre, class_name: "Sobre", foreign_key: :sobre_id

  validates :monto, numericality: { greater_than: 0 }
end
