# Sobremanía

Aplicación educativa para organizar ingresos y aprender a administrar el dinero mediante sobres presupuestarios personalizables. Permite visualizar la distribución del dinero y consultar el saldo disponible en cada sobre sin tener que llevar las cuentas de memoria.

Sobremanía no es una aplicación bancaria: no se conecta a cuentas ni tarjetas, y no consulta ni controla movimientos bancarios.

## Distribución de referencia

El método de los sobres suele partir de esta distribución, que puede adaptarse a las necesidades de cada persona:

| Categoría | Porcentaje |
| --- | ---: |
| Gastos básicos | 50% |
| Ahorro | 10% |
| Libertad financiera | 10% |
| Educación | 10% |
| Diversión | 10% |
| Donaciones o caridad | 10% |

## Funcionalidades

- Crear y personalizar sobres con nombre, categoría, porcentaje, objetivo, color e icono.
- Distribuir automáticamente los ingresos entre los sobres porcentuales o asignar un ingreso a un sobre específico.
- Registrar ingresos, gastos y transferencias entre sobres.
- Consultar saldos y movimientos asociados a cada sobre.
- Validar que la distribución porcentual activa sume el 100%.
- Alternar entre los temas claro y oscuro.

## Tecnologías

- Ruby 4.0.6 y Ruby on Rails 8.1.
- PostgreSQL.
- Hotwire (Turbo y Stimulus) e import maps.
- CSS.
- Docker y Kamal para despliegue opcional.

## Requisitos

- Ruby 4.0.6.
- Bundler.
- PostgreSQL instalado y en ejecución.

## Instalación y ejecución

1. Clona el repositorio (sustituye `<usuario>` por la cuenta propietaria en GitHub):

   ```sh
   git clone https://github.com/<usuario>/Sobremania.git
   cd Sobremania
   ```

2. Instala las dependencias:

   ```sh
   bundle install
   ```

3. Configura la conexión a PostgreSQL. La configuración local usa el usuario `postgres`; si tu servidor requiere contraseña, define `SOBREMANIA_DATABASE_PASSWORD` en tu entorno. En PowerShell:

   ```powershell
   $env:SOBREMANIA_DATABASE_PASSWORD = "tu_clave_local_de_postgresql"
   ```

   En macOS o Linux:

   ```sh
   export SOBREMANIA_DATABASE_PASSWORD='tu_clave_local_de_postgresql'
   ```

   No guardes contraseñas ni claves en el repositorio.

4. Prepara la base de datos y ejecuta la aplicación:

   ```sh
   bin/rails db:prepare
   bin/rails server
   ```

5. Abre <http://localhost:3000>.

También puedes usar `bin/setup --skip-server` para instalar las dependencias y preparar la base de datos en un solo paso.

## Pruebas

Ejecuta las pruebas con:

```sh
bin/rails test
```

Las pruebas de sistema se pueden ejecutar con:

```sh
bin/rails test:system
```

## Licencia

Este proyecto está disponible bajo la licencia MIT. Consulta el archivo [LICENSE](LICENSE).
