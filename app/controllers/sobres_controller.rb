class SobresController < ApplicationController
  before_action :set_sobre, only: %i[show edit update destroy]

  def index
    @sobres = Sobre.includes(:tipo_sobre).order(:nombre)
    @suma_total_porcentajes = Sobre.where(tiene_porcentaje: true).sum(:porcentaje)
  end

  def show
    @sobre_ingresos = @sobre.sobre_ingresos.includes(:ingreso).order(created_at: :desc)
    @gasto_sobres = @sobre.gasto_sobres.includes(:gasto).order(created_at: :desc)
  end

  def new
    @sobre = Sobre.new(tiene_porcentaje: true)
    cargar_datos_formulario
  end

  def create
    @sobre = Sobre.new(sobre_params)

    if @sobre.save
      redirect_to sobres_path, notice: "Sobre creado correctamente."
    else
      cargar_datos_formulario
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    cargar_datos_formulario
  end

  def update
    if @sobre.update(sobre_params)
      redirect_to detalle_sobre_path(@sobre), notice: "Sobre actualizado correctamente."
    else
      cargar_datos_formulario
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @sobre.destroy!
    redirect_to sobres_path, notice: "Sobre eliminado correctamente.", status: :see_other
  end

  private

  def set_sobre
    @sobre = Sobre.find(params[:id])
  end

  def sobre_params
    params.require(:sobre).permit(:tipo_sobre_id, :nombre, :porcentaje, :objetivo, :tiene_porcentaje, :sobre_a_reducir_id, :icono, :color)
  end

  def cargar_datos_formulario
    @tipos_sobre = TipoSobre.order(:nombre)
    # Excluimos el sobre actual si estamos editando para que no se seleccione a sí mismo
    @sobres_disponibles = @sobre.persisted? ? Sobre.where.not(id: @sobre.id).where(tiene_porcentaje: true) : Sobre.where(tiene_porcentaje: true)
  end
end