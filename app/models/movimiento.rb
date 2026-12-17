class Movimiento < ApplicationRecord
  self.table_name = "movimiento"

  belongs_to :sobre_origen, class_name: "Sobre", foreign_key: :sobre_origen_id
  belongs_to :sobre_destino, class_name: "Sobre", foreign_key: :sobre_destino_id

  validates :monto, numericality: { greater_than: 0 }
  validates :fecha, presence: true
  validate :sobres_deben_ser_distintos

  private

  def sobres_deben_ser_distintos
    return unless sobre_origen_id.present? && sobre_origen_id == sobre_destino_id

    errors.add(:sobre_destino, "debe ser distinto del sobre de origen")
  end
end
