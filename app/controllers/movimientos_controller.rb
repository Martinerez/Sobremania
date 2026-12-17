class MovimientosController < ApplicationController
  def new
    @movimiento = Movimiento.new(fecha: Date.current)
    cargar_sobres
  end

  def create
    @movimiento = Movimiento.new(movimiento_params)

    if @movimiento.save
      redirect_to detalle_sobre_path(@movimiento.sobre_origen), notice: "Transferencia registrada correctamente."
    else
      cargar_sobres
      render :new, status: :unprocessable_entity
    end
  end

  private

  def cargar_sobres
    @sobres = Sobre.order(:nombre)
  end

  def movimiento_params
    params.require(:movimiento).permit(:sobre_origen_id, :sobre_destino_id, :monto, :fecha)
  end
end
