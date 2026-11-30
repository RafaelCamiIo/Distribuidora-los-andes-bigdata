# 📊 Distribuidora Los Andes S.A.C. — Solución BI & Big Data

Repositorio oficial del proyecto final para el curso de **Base de Datos Avanzadas y Big Data (NRC 26046)** — **Universidad Privada del Norte (UPN)**, ciclo 2026-2.

## 👥 Equipo de Ingeniería (Grupo N.° 6)
* **Camilo Mora, Rafael Alexander** — Diseño Dimensional y Data Mart
* **Chuzon Alexander, Cristhopher Jael** — Dashboards e Indicadores en Power BI
* **Hilasaca Aguilar, Pedro Enrique** — Automatización ETL, Control de Calidad y Pruebas
* **Sanchez Garcia Urrutia, Gerardo Haziel** — Pipeline Big Data en Databricks / PySpark
* **Suarez Larico, Jhohanne Lorenzo** — Modelado Relacional OLTP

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

## ⚙️ Pasos para reproducir el proyecto

1. **SQL Server (BI):** Ejecutar los scripts de `E-06_Scripts_SQL_y_Notebooks/` en orden, colocando los archivos `.txt` de `E-01/` en `C:\txt\`. Verificar en `etl_log` la carga de **2,500 filas** y **S/ 105,595.75**.
2. **Power BI:** Abrir los archivos `.pbix` de `E-07/` y presionar **Actualizar**.
3. **Databricks (Big Data):** Cargar `E-03_Datos_Sinteticos_BigData/productos.csv` en Databricks y ejecutar los notebooks de `E-06_Scripts_SQL_y_Notebooks/`.














































