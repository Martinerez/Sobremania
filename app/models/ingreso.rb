class Ingreso < ApplicationRecord
  self.table_name = "ingreso"

  has_many :sobre_ingresos, class_name: "SobreIngreso", foreign_key: :ingreso_id, dependent: :destroy
  has_many :sobres, through: :sobre_ingresos, source: :sobre

  validates :monto, numericality: { greater_than: 0 }
  validates :tipo, :fecha, presence: true

  # Atributo virtual para recibir qué tipo de destino eligió el usuario en el formulario
  attr_accessor :tipo_destino, :sobre_especifico_id

  after_create :procesar_destino!

  private

  def procesar_destino!
    ActiveRecord::Base.transaction do
      if tipo_destino == "sobre" && sobre_especifico_id.present?
        # CASO 1: Todo el ingreso va a un solo sobre específico
        sobre = Sobre.find(sobre_especifico_id)
        sobre_ingresos.create!(sobre: sobre, monto: monto)
      else
        # CASO 2: Distribución automática por porcentajes (comportamiento original)
        Sobre.find_each do |sobre|
          monto_asignado = (monto * (sobre.porcentaje || 0) / 100.0).round(2)
          next unless monto_asignado.positive?

          sobre_ingresos.create!(sobre: sobre, monto: monto_asignado)
        end
      end
    end
  end
end