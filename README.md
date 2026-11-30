# 📊 Distribuidora Los Andes S.A.C. — Solución BI & Big Data

Repositorio oficial del proyecto final para el curso de **Base de Datos Avanzadas y Big Data (NRC 26046)** — **Universidad Privada del Norte (UPN)**, ciclo 2026-2.

## 👥 Equipo de Ingeniería (Grupo N.° 6)
* **Camilo Mora, Rafael Alexander** — Diseño Dimensional y Data Mart
* **Chuzon Alexander, Cristhopher Jael** — Dashboards e Indicadores en Power BI
* **Hilasaca Aguilar, Pedro Enrique** — Automatización ETL, Control de Calidad y Pruebas
* **Sanchez Garcia Urrutia, Gerardo Haziel** — Pipeline Big Data en Databricks / PySpark
* **Suarez Larico, Jhohanne Lorenzo** — Modelado Relacional OLTP

---
 Descripción del proyecto

El proyecto consiste en desarrollar una solución integrada de Inteligencia de Negocios (BI) y Big Data para Distribuidora Los Andes S.A.C.

Se implementa una solución basada en SQL Server y Power BI para la gestión y análisis de información comercial. Asimismo, se utiliza Apache Spark mediante Databricks para procesar un conjunto ampliado de 50 000 registros de productos.
El desarrollo comprende el modelado de datos, procesos ETL, control de calidad, construcción de un Data Mart, elaboración de dashboards y experimentos de rendimiento.

---
## 🗂️ Estructura Ordenada de Evidencias

| Código | Carpeta | Contenido |
| :--- | :--- | :--- |
| **E-01** | `E-01_Dataset_Original/` | Archivos planos originales (`stg_venta.txt`, `stg_empleado.txt`, `stg_proveedor.txt`). |
| **E-02** | `E-02_Dataset_Procesado_Calidad/` | Dataset procesado y perfil de calidad de datos. |
| **E-03** | `E-03_Datos_Sinteticos_BigData/` | Dataset ampliado `productos.csv` (50,000 registros) para Big Data. |
| **E-05** | `E-05_Diagramas_Arquitectura/` | Diagramas entidad-relación (OLTP), modelo estrella y flujo integrado. |
| **E-06** | `E-06_Scripts_SQL_y_Notebooks/` | Scripts SQL (`.sql`) y notebooks de PySpark (`.ipynb`). |
| **E-07** | `E-07_Resultados_BI/` | Dashboards interactivos en Power BI (`.pbix`). |
| **E-08** | `E-08_Resultados_BigData/` | Resultados de ejecución en Databricks y tabla Delta Lake. |
| **E-09** | `E-09_Comparacion_Escenarios/` | Comparativo de rendimiento entre SQL Server (BI) y Apache Spark (Big Data). |
| **E-10** | `E-10_Logs_y_Capturas/` | Bitácora `etl_log` y capturas de validación (`T-01` a `T-09`). |
| **E-13** | `E-13_Solucion_BI_Demostracion/` | Guía de ejecución y demostración de la solución BI. |
| **E-14** | `E-14_Solucion_BigData_Demostracion/` | Guía paso a paso de ejecución en Databricks. |
| **E-17** | `E-17 Experimentos/` | Experimentos individuales detallados por cada integrante del equipo. |

---
## ⚙️ Guía de ejecución del proyecto

A continuación, se presentan los pasos para reproducir las soluciones implementadas.

### 📥 Preparación de los archivos

1. Ingresar al repositorio de GitHub.
2. Identificar las carpetas de evidencias y los archivos necesarios para la ejecución.
3. Revisar los scripts SQL y notebooks ubicados en `E-06_Scripts_SQL_y_Notebooks/`.

---

### 🗄️  Ejecución de la solución BI

**Herramientas utilizadas:** SQL Server y Power BI.

#### Paso 1. Preparar los datos originales

1. Ingresar a la carpeta `E-01_Dataset_Original/`.
2. Identificar los archivos planos originales:
   - `stg_venta.txt`
   - `stg_empleado.txt`
   - `stg_proveedor.txt`
3. Colocar los archivos en la ruta `C:\txt\`, de acuerdo con la configuración de los scripts.

#### Paso 2. Ejecutar los scripts SQL

1. Abrir SQL Server Management Studio (SSMS).
2. Conectarse al servidor SQL Server.
3. Ingresar a la carpeta `E-06_Scripts_SQL_y_Notebooks/`.
4. Ejecutar los scripts SQL en el orden establecido para crear y cargar las estructuras de la solución.
5. Verificar los registros de ejecución en la tabla `etl_log`.

#### Paso 3. Verificar la carga de información

Comprobar que el proceso ETL haya realizado correctamente la carga de:

- **Registros cargados:** 2 500 filas.
- **Importe total de ventas:** S/ 105,595.75.

#### Paso 4. Visualizar los dashboards

1. Ingresar a `E-07_Resultados_BI/`.
2. Abrir los archivos de Power BI (`.pbix`).
3. Seleccionar la opción **Actualizar** para cargar la información disponible desde el Data Mart.
4. Revisar los indicadores y dashboards desarrollados.

---

### ⚡ Ejecución de la solución Big Data

**Herramientas utilizadas:** Databricks.

#### Paso 1. Preparar el dataset

1. Ingresar a `E-03_Datos_Sinteticos_BigData/`.
2. Ubicar el archivo `productos.csv`.
3. Este archivo contiene el conjunto de datos ampliado de **50 000 registros** utilizado para los experimentos de Big Data.

#### Paso 2. Cargar los datos en Databricks

1. Ingresar al entorno de Databricks.
2. Crear o utilizar el espacio de trabajo correspondiente al proyecto.
3. Cargar el archivo `productos.csv` en el volumen de almacenamiento configurado.
4. Verificar que el archivo se encuentre disponible para su lectura.

#### Paso 3. Ejecutar los notebooks
1. Ingresar a `E-06_Scripts_SQL_y_Notebooks/`.
2. Ejecutar las celdas en el orden establecido.
3. Revisar los procesos de lectura, transformación y procesamiento de los datos.

#### Paso 4. Verificar los resultados

1. Comprobar la cantidad de registros procesados.
2. Revisar los resultados de las consultas y operaciones realizadas.
3. Verificar la información almacenada en Delta Lake.
4. Consultar las evidencias de ejecución en `E-08_Resultados_BigData/`.

---

### 📊  Revisión de experimentos y comparación

Para revisar las pruebas realizadas durante el proyecto:

1. Ingresar a `E-17_Experimentos/` para consultar los experimentos individuales.
2. Revisar `E-09_Comparacion_Escenarios/` para visualizar la comparación entre SQL Server y Apache Spark.
3. Consultar `E-10_Logs_y_Capturas/` para revisar las capturas y registros de validación.
4. Analizar los resultados obtenidos en cuanto a latencia, throughput y procesamiento de datos.

---

### 📁 Evidencias
Las carpetas del repositorio contienen los archivos, scripts, diagramas, resultados y capturas que permiten revisar el desarrollo del proyecto.

Se recomienda consultar las carpetas según el componente que se desee revisar: BI, Big Data, arquitectura, experimentos o demostraciones.












































