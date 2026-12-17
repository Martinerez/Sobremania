class HomeController < ApplicationController
  def index
    @sobres = Sobre.includes(:tipo_sobre).order(:nombre)
    @suma_total_porcentajes = Sobre.where(tiene_porcentaje: true).sum(:porcentaje)
  end
end