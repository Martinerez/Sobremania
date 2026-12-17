class TipoSobre < ApplicationRecord
  self.table_name = "tipo_sobre"

  has_many :sobres, class_name: "Sobre", foreign_key: :tipo_sobre_id, dependent: :restrict_with_exception

  validates :nombre, presence: true
end
