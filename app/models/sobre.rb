class Sobre < ApplicationRecord
  self.table_name = "sobre"

  belongs_to :tipo_sobre, class_name: "TipoSobre", foreign_key: :tipo_sobre_id
  has_many :sobre_ingresos, class_name: "SobreIngreso", foreign_key: :sobre_id, dependent: :destroy
  has_many :ingresos, through: :sobre_ingresos, source: :ingreso
  has_many :gasto_sobres, class_name: "GastoSobre", foreign_key: :sobre_id, dependent: :destroy
  has_many :gastos, through: :gasto_sobres, source: :gasto
  has_many :movimientos_origen, class_name: "Movimiento", foreign_key: :sobre_origen_id, dependent: :restrict_with_exception
  has_many :movimientos_destino, class_name: "Movimiento", foreign_key: :sobre_destino_id, dependent: :restrict_with_exception

  attr_accessor :sobre_a_reducir_id

  validates :nombre, presence: true
  
  # Validación opcional: si quieres asegurar que siempre tenga un icono asignado
  validates :icono, presence: true

  # El porcentaje solo es requerido y validado numéricamente si participa en la distribución
  validates :porcentaje, numericality: { greater_than_or_equal_to: 0, less_than_or_equal_to: 100 }, if: :tiene_porcentaje?
  validates :objetivo, numericality: { greater_than: 0 }, allow_nil: true

  validate :suma_porcentajes_debe_ser_cien, if: :tiene_porcentaje?
  before_save :ajustar_porcentajes_en_guardado
  before_destroy :devolver_porcentaje_al_eliminar

  # Asigna porcentaje 0 automáticamente si no tiene porcentaje
  before_validation :limpiar_porcentaje_si_no_aplica
  
  # Asigna un icono por defecto si el usuario no selecciona ninguno
  before_validation :asignar_icono_por_defecto, on: :create

  before_validation :set_default_color, on: :create
  # ==========================================
  # CÁLCULO DEL SALDO DINÁMICO (DERIVADO)
  # ==========================================
  def saldo_actual
    total_ingresos = sobre_ingresos.sum(:monto)
    total_gastos = gasto_sobres.sum(:monto)
    
    total_movimientos_entrantes = movimientos_destino.sum(:monto)
    total_movimientos_salientes = movimientos_origen.sum(:monto)

    (total_ingresos + total_movimientos_entrantes) - (total_gastos + total_movimientos_salientes)
  end

  private

  def asignar_icono_por_defecto
    self.icono = "folder" if icono.blank?
  end

  def limpiar_porcentaje_si_no_aplica
    unless tiene_porcentaje?
      self.porcentaje = 0.0
      self.sobre_a_reducir_id = nil
    end
  end

  def suma_porcentajes_debe_ser_cien
    return unless tiene_porcentaje?

    otros_sobres_suma = Sobre.where.not(id: id).where(tiene_porcentaje: true).sum(:porcentaje).to_f
    
    reduccion = 0.0
    if sobre_a_reducir_id.present?
      if new_record?
        reduccion = porcentaje.to_f
      else
        reduccion = porcentaje.to_f - porcentaje_was.to_f
      end
    end

    suma_proyectada = otros_sobres_suma - reduccion + porcentaje.to_f

    if suma_proyectada != 100.0
      errors.add(:base, "La suma total de los porcentajes de todos los sobres debe ser exactamente 100% (actualmente sumaría #{suma_proyectada}%)")
    end
  end

  def ajustar_porcentajes_en_guardado
    return unless tiene_porcentaje?

    if new_record?
      if sobre_a_reducir_id.present?
        sobre_a_reducir = Sobre.find_by(id: sobre_a_reducir_id)
        if sobre_a_reducir && sobre_a_reducir != self
          nuevo_valor = sobre_a_reducir.porcentaje - porcentaje.to_f
          if nuevo_valor >= 0
            sobre_a_reducir.update_column(:porcentaje, nuevo_valor)
          else
            errors.add(:base, "El sobre seleccionado para reducir no tiene suficiente porcentaje disponible.")
            throw(:abort)
          end
        end
      end
    else
      if porcentaje_changed?
        diferencia = porcentaje - porcentaje_was
        if sobre_a_reducir_id.present?
          sobre_a_reducir = Sobre.find_by(id: sobre_a_reducir_id)
          if sobre_a_reducir && sobre_a_reducir != self
            nuevo_valor = sobre_a_reducir.porcentaje - diferencia
            if nuevo_valor >= 0
              sobre_a_reducir.update_column(:porcentaje, nuevo_valor)
            else
              errors.add(:base, "El sobre seleccionado para reducir no tiene suficiente porcentaje disponible.")
              throw(:abort)
            end
          end
        end
      end
    end
  end

  def devolver_porcentaje_al_eliminar
    return unless tiene_porcentaje?

    otros_con_porcentaje = Sobre.where(tiene_porcentaje: true).where.not(id: id)

    if otros_con_porcentaje.empty?
      errors.add(:base, "No puedes eliminar este sobre porque debe existir al menos un sobre activo en el sistema.")
      throw(:abort)
    else
      gastos_basicos = otros_con_porcentaje.find_by("nombre ILIKE ?", "%gastos basicos%")
      gastos_basicos ||= otros_con_porcentaje.first

      if gastos_basicos
        nuevo_valor = gastos_basicos.porcentaje + porcentaje.to_f
        gastos_basicos.update_column(:porcentaje, nuevo_valor)
      end
    end
  end

  def set_default_color
    self.color = "#1d8cf8" if color.blank?
  end
end