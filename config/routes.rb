Rails.application.routes.draw do
  get "sobres/:id/detalle", to: "sobres#show", as: :detalle_sobre

  resources :sobres
  resources :gastos
  resources :ingresos
  resources :movimientos, only: %i[new create]

  get "transferencias/nueva", to: "movimientos#new", as: :nueva_transferencia
  post "transferencias", to: "movimientos#create", as: :transferencias

  root "home#index"
end