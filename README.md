# FarmaBarrio — Red Colaborativa de Farmacias Independientes del Perú
### Proyecto Final y Sustentación (Semana 17) | Universidad Tecnológica del Perú (UTP)
**Curso:** Base de Datos II (Sección 41483)  
**Docente:** Mag. José Bustamante  
**Equipo:** Grupo 2 (Objetivo de Calificación: 20/20)

---

## Integrantes del Grupo y Roles Oficiales
| N° | Apellidos y Nombres | Rol Técnico Especializado | Asignación Principal |
|---|---|---|---|
| 1 | **Quiñones Diego, Maykel Piero** | Líder / Arquitecto de Datos Global | Arquitectura Global + PostgreSQL Catálogo & SAVEPOINT |
| 2 | **Wong Villanueva, Leonardo Josué** | Especialista PostgreSQL / Fragmentación y Replicación | PostgreSQL LIST (`fb_frag`) & Replicación Lógica (`pub_farmabarrio_retail`) |
| 3 | **Garcia Espejo, Nicole Andrea** | Especialista Oracle XE / PL-SQL & RBAC | Oracle Finanzas B2B, Fragmentación RANGE & Seguridad RBAC (`ORA-01031`) |
| 4 | **Matencio Paucar, Jorge Fabian** | Especialista NoSQL / MongoDB & Cassandra | MongoDB Replica Set `rs0` & Cassandra Clúster `RF=3` |
| 5 | **Rojas Pérez, Dereck Daniel** | Especialista Big Data / Hadoop HDFS & Backups | Hadoop Data Lake (`#32..#36`), Spark/HiveQL & Suite de Backups Reales |

---

## Topología de Arquitectura Multi-Motor (36 Entidades Reales Homologadas)
El ecosistema implementa 5 motores complementarios con **36 entidades** y **26,278 registros consolidados** (cumpliendo la regla UTP de al menos 35 entidades y 500 tuplas):
1. **PostgreSQL 18 (12 Entidades, 21,398 filas base):** Transaccional Retail B2C con fragmentación horizontal `PARTITION BY LIST` por `farmacia_id` (`venta_norte`, `venta_este`, `venta_sur`, `venta_otros`) en esquema `fb_frag` y publicación lógica `pub_farmabarrio_retail`.
2. **Oracle Database XE 21c (12 Entidades, 3,280 filas base + 500 particionadas en `XEPDB1`):** Módulo Financiero B2B en `FARMABARRIO_OWNER` con fragmentación horizontal `PARTITION BY RANGE` (`P_2024`, `P_2025`, `P_FUTURO`), verificación real en vivo y exportación Data Pump `farmabarrio_oracle_full.dmp`.
3. **MongoDB 9.0 (4 Colecciones, 800 documentos):** Marketplace B2C validado mediante `$jsonSchema`, 6 índices, 5 pipelines `$aggregate` y Replica Set `rs0` de 3 nodos en Docker.
4. **Apache Cassandra 5.0 (3 Tablas, 800 filas):** Series de tiempo (`ventas_periodo`, `demanda_medicamento_dia`, `precios_historicos`), clúster `RF=3`, 5 índices SAI y 5 UDFs Java.
5. **Apache Hadoop 3.3+ (5 Tablas Externas Hive #32–#36):** Data Lake empresarial sobre HDFS y YARN (`farmabarrio_datalake`) con formatos Parquet/ORC, 5 consultas HiveQL y PySpark.

---

## Estructura Oficial del Repositorio (Canvas UTP)
```text
BASE DE DATOS 2/
├── 1. Informe_Base_Datos.docx           # Informe técnico oficial (texto estricto #000000)
├── 1. Informe_Base_Datos.pdf            # Informe técnico oficial compilado a PDF
├── Sustentacion_FarmaBarrio_Grupo2.pptx # Diapositivas de sustentación oral (12 láminas 16:9)
├── GUION_SUSTENTACION_ORAL_GRUPO2.md    # Guion oral completo + Live Demo
├── TARJETAS_DEFENSA_INDIVIDUAL.md       # Fichas de defensa por integrante
├── DEMO_EN_VIVO.bat                     # Comandos ejecutables de demostración
├── 2. Anexos/
│   ├── 2.1 Project_Charter.docx
│   ├── 2.2 Diccionario_datos.xlsx       # Catálogo oficial de las 36 entidades (6 hojas)
│   ├── Business_Model_Canvas_FarmaBarrio.pdf
│   └── Cronograma_Proyecto_FarmaBarrio.pdf
├── 3. Scripts/
│   ├── Arquitectura_Global_FarmaBarrio_HD.png
│   ├── 3.1 Postgresql/                  # Scripts 1..7, DiagramaLogico.jpg, Fragmentacion/, Replicacion/
│   ├── 3.2 Oracle/                      # Scripts 1..7, DiagramaLogico.jpg, Fragmentacion/
│   ├── 3.3 MongoDB/                     # Scripts 1..7, DiagramaLogico.jpg, Replicacion/
│   ├── 3.4 Cassandra/                   # Scripts 1..7, DiagramaLogico.jpg, Replicacion/
│   └── 3.5 Hadoop/                      # Hive (#32..#36), Ingestion, PySpark, Snapshots, HiveQL
└── 4. Backups/                          # SQL integral PG/Oracle, farmabarrio_oracle_full.dmp + .log, dump_mongodb/, snapshot_cassandra/, Verificar_Restauracion_Total.*
```

---

## Entregables y Enlaces de Acceso
- **Repositorio GitHub:** [dereckdanielrojasperez-1/FarmaBarrio-Avance2](https://github.com/dereckdanielrojasperez-1/FarmaBarrio-Avance2)
