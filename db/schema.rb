# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_11_20_043937) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "gasto", force: :cascade do |t|
    t.string "nombre", null: false
    t.decimal "monto", precision: 12, scale: 2, null: false
    t.date "fecha", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "gasto_sobre", force: :cascade do |t|
    t.bigint "gasto_id", null: false
    t.bigint "sobre_id", null: false
    t.decimal "monto", precision: 12, scale: 2, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["gasto_id"], name: "index_gasto_sobre_on_gasto_id"
    t.index ["sobre_id"], name: "index_gasto_sobre_on_sobre_id"
  end

  create_table "ingreso", force: :cascade do |t|
    t.decimal "monto", precision: 12, scale: 2, null: false
    t.string "tipo", null: false
    t.date "fecha", null: false
    t.string "nombre"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "movimiento", force: :cascade do |t|
    t.bigint "sobre_origen_id", null: false
    t.bigint "sobre_destino_id", null: false
    t.decimal "monto", precision: 12, scale: 2, null: false
    t.date "fecha", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["sobre_destino_id"], name: "index_movimiento_on_sobre_destino_id"
    t.index ["sobre_origen_id"], name: "index_movimiento_on_sobre_origen_id"
  end

  create_table "sobre", force: :cascade do |t|
    t.bigint "tipo_sobre_id", null: false
    t.string "nombre", null: false
    t.decimal "porcentaje", precision: 5, scale: 2, null: false
    t.decimal "objetivo", precision: 12, scale: 2
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.boolean "tiene_porcentaje", default: true, null: false
    t.string "icono", default: "House"
    t.string "color", default: "#1d8cf8", null: false
    t.index ["tipo_sobre_id"], name: "index_sobre_on_tipo_sobre_id"
  end

  create_table "sobre_ingreso", force: :cascade do |t|
    t.bigint "ingreso_id", null: false
    t.bigint "sobre_id", null: false
    t.decimal "monto", precision: 12, scale: 2, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["ingreso_id"], name: "index_sobre_ingreso_on_ingreso_id"
    t.index ["sobre_id"], name: "index_sobre_ingreso_on_sobre_id"
  end

  create_table "tipo_sobre", force: :cascade do |t|
    t.string "nombre", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  add_foreign_key "gasto_sobre", "gasto"
  add_foreign_key "gasto_sobre", "sobre"
  add_foreign_key "movimiento", "sobre", column: "sobre_destino_id"
  add_foreign_key "movimiento", "sobre", column: "sobre_origen_id"
  add_foreign_key "sobre", "tipo_sobre"
  add_foreign_key "sobre_ingreso", "ingreso"
  add_foreign_key "sobre_ingreso", "sobre"
end
