class Gasto < ApplicationRecord
  self.table_name = "gasto"

  has_many :gasto_sobres, class_name: "GastoSobre", foreign_key: :gasto_id, dependent: :destroy
  has_many :sobres, through: :gasto_sobres, source: :sobre

  validates :nombre, :fecha, presence: true
  validates :monto, numericality: { greater_than: 0 }

  # Atributo virtual para recibir el sobre desde los formularios (new y edit)
  attr_accessor :sobre_id

  after_save :asignar_o_actualizar_sobre!

  private

  def asignar_o_actualizar_sobre!
    return unless sobre_id.present?

    ActiveRecord::Base.transaction do
      # Si ya tenía un sobre asociado, lo actualizamos o reemplazamos
      gasto_sobre = gasto_sobres.find_or_initialize_by(gasto_id: id)
      gasto_sobre.sobre_id = sobre_id
      gasto_sobre.monto = monto # El gasto completo se descuenta de ese sobre
      gasto_sobre.save!
    end
  end
end