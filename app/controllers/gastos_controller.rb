class GastosController < ApplicationController
  before_action :set_gasto, only: %i[show edit update destroy]

  def index
    @gastos = Gasto.order(fecha: :desc)
  end

  def show
    @gasto_sobres = @gasto.gasto_sobres.includes(:sobre)
  end

  def new
    @gasto = Gasto.new(fecha: Date.current)
  end

  def create
    @gasto = Gasto.new(gasto_params)

    if @gasto.save
      redirect_to gastos_path, notice: "Gasto registrado correctamente."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    # Precargamos el sobre actual si ya tiene uno asignado para que aparezca seleccionado
    @gasto.sobre_id = @gasto.sobres.first&.id
  end

  def update
    if @gasto.update(gasto_params)
      redirect_to gastos_path, notice: "Gasto actualizado correctamente."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @gasto.destroy!
    redirect_to gastos_path, notice: "Gasto eliminado correctamente.", status: :see_other
  end

  private

  def set_gasto
    @gasto = Gasto.find(params[:id])
  end

  def gasto_params
    # Agregamos :sobre_id a los permitidos
    params.require(:gasto).permit(:nombre, :monto, :fecha, :sobre_id)
  end
end