class SobreIngreso < ApplicationRecord
  self.table_name = "sobre_ingreso"

  belongs_to :ingreso, class_name: "Ingreso", foreign_key: :ingreso_id
  belongs_to :sobre, class_name: "Sobre", foreign_key: :sobre_id

  validates :monto, numericality: { greater_than: 0 }
end
