class IngresosController < ApplicationController
  before_action :set_ingreso, only: %i[show edit update destroy]

  def index
    @ingresos = Ingreso.order(fecha: :desc)
  end

  def show
    @sobre_ingresos = @ingreso.sobre_ingresos.includes(:sobre)
  end

  def new
    @ingreso = Ingreso.new(fecha: Date.current)
  end

  def create
    @ingreso = Ingreso.new(ingreso_params)

    if @ingreso.save
      redirect_to ingresos_path, notice: "Ingreso registrado correctamente."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    # Si vas a permitir editar, ten en cuenta que la redistribución dependerá de si quieres recalcular los sobre_ingresos
  end

  def update
    if @ingreso.update(ingreso_params)
      redirect_to ingresos_path, notice: "Ingreso actualizado correctamente."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @ingreso.destroy!
    redirect_to ingresos_path, notice: "Ingreso eliminado correctamente.", status: :see_other
  end

  private

  def set_ingreso
    @ingreso = Ingreso.find(params[:id])
  end

  def ingreso_params
    # Agregamos :tipo_destino y :sobre_especifico_id a los permitidos
    params.require(:ingreso).permit(:monto, :tipo, :fecha, :nombre, :tipo_destino, :sobre_especifico_id)
  end
end