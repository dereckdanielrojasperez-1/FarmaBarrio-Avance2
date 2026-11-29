# GUION DE SUSTENTACIÓN ORAL, LIVE DEMO Y BANCO DE DEFENSA TÉCNICA (20/20)
**Proyecto:** FarmaBarrio — Red Colaborativa de Farmacias Independientes del Perú
**Curso:** Base de Datos II (Sección 41483) | **Docente:** Mag. José Bustamante
**Duración Total de Exposición:** 7 a 9 Minutos (+ 2 Minutos de Demostración Práctica)
**Calificación Objetivo:** 20 / 20 (Evaluación Final)

---

## ROL Y CRONOGRAMA DE INTERVENCIÓN POR INTEGRANTE

| Minuto | Integrante Responsable | Rol Técnico | Tema Asignado | Láminas PPTX |
|---|---|---|---|---|
| **00:00 - 01:45** | **Quiñones Diego, Maykel Piero** | Líder / Arquitecto de Datos Global | Introducción, Problemática & Arquitectura Global HD | Diapositivas 1, 2, 3, 4 |
| **01:45 - 03:15** | **Wong Villanueva, Leonardo Josué** | Especialista PostgreSQL / Fragmentación y Replicación | Capa Relacional PostgreSQL 18, Fragmentación LIST & Replicación Lógica | Diapositivas 5, 9 |
| **03:15 - 04:45** | **Garcia Espejo, Nicole Andrea** | Especialista Oracle XE / PL-SQL & RBAC | Capa Empresarial Oracle XE 21c, RANGE & Seguridad RBAC | Diapositivas 5, 9, 10 |
| **04:45 - 06:15** | **Matencio Paucar, Jorge Fabian** | Especialista NoSQL / MongoDB & Cassandra | Capa NoSQL (MongoDB rs0 & Cassandra RF=3 SAI/UDF) | Diapositivas 6, 7 |
| **06:15 - 07:45** | **Rojas Pérez, Dereck Daniel** | Especialista Big Data / Hadoop & Backups | Capa Big Data Lake Hadoop (5 Tablas Hive) & Backups Reales | Diapositivas 8, 10 |
| **07:45 - 08:30** | **Maykel Quiñones & Equipo** | Todo el Grupo | Conclusiones, Repositorio GitHub & Transición a Demo | Diapositiva 12 |
| **08:30 - 10:30** | **Live Demo (2 min)** | Todo el Grupo | Ejecución de los 5 Comandos Reales (`DEMO_EN_VIVO.bat`) | Diapositiva 11 |

---

# GUION DETALLADO PALABRA POR PALABRA (100% ALINEADO A LOS SCRIPTS REALES)

### BLOQUE 1: INTRODUCCIÓN Y ARQUITECTURA GLOBAL (00:00 - 01:45)
**Expositor: Maykel Piero Quiñones Diego (Líder / Arquitecto de Datos Global)**

> *"Buenos días, estimado docente Mag. José Bustamante y compañeros presentes. Somos el Grupo 2 y hoy sustentamos la entrega final de nuestro proyecto: **FarmaBarrio: Red Colaborativa de Farmacias Independientes del Perú**.*
>
> *En el Perú, las boticas independientes sufren desventaja frente a las grandes cadenas farmacéuticas por falta de compras corporativas consolidadas, quiebres de inventario y nula visibilidad digital. FarmaBarrio resuelve esto integrando un ecosistema federado que conecta el stock barrial con el consumidor final y consolida compras B2B ante laboratorios.*
>
> *Para lograrlo, implementamos una **Arquitectura Multi-Motor Distribuida** con **36 entidades reales homologadas** y **26,278 registros consolidados** (cumpliendo el mínimo de 7 entidades por integrante y 500 tuplas en tablas principales):*
> 1. ***PostgreSQL 18 (12 entidades, 21,398 filas):** 11 tablas transaccionales retail (`categoria`, `marca`, `laboratorio`, `medicamento`, `farmacia`, `empleado`, `cliente`, `inventario`, `movimiento_inventario`, `venta`, `detalle_venta`) + 1 tabla particionada (`fb_frag.venta_particionada`).*
> 2. ***Oracle Database XE 21c (12 entidades, 3,280 filas base + 500 particionadas en `XEPDB1`):** 11 tablas base (incluyendo `medicamento_ref`) + `compra_particionada`.*
> 3. ***MongoDB 9.0 (4 colecciones, 800 documentos):** `ventas_historicas`, `resenas`, `auditoria_eventos`, `logs_marketplace`.*
> 4. ***Apache Cassandra 5.0 (3 tablas, 800 filas):** `ventas_periodo`, `demanda_medicamento_dia`, `precios_historicos`.*
> 5. ***Apache Hadoop 3.3+ / Hive (5 tablas externas):** Data Lake analítico con entidades #32 al #36 (`hdp_*`).*
>
> *Doy pase a Leonardo Wong para detallar PostgreSQL."*

---

### BLOQUE 2: POSTGRESQL, FRAGMENTACIÓN LIST Y REPLICACIÓN LÓGICA (01:45 - 03:15)
**Expositor: Leonardo Josué Wong Villanueva (Especialista PostgreSQL / Fragmentación y Replicación)**

> *"Gracias, Maykel. En **PostgreSQL 18** gestionamos la capa retail B2C. Implementamos **Fragmentación Horizontal por LIST** en el esquema `fb_frag` sobre la tabla `venta_particionada` usando `farmacia_id` como clave, distribuyendo nuestras 10 boticas reales de Lima Metropolitana:*
> - *`fb_frag.venta_norte`: `FOR VALUES IN (2, 3, 6, 10)`*
> - *`fb_frag.venta_este`: `FOR VALUES IN (1, 4, 8)`*
> - *`fb_frag.venta_sur`: `FOR VALUES IN (5, 7, 9)`*
> - *`fb_frag.venta_otros`: `DEFAULT`.*
>
> *Esto activa el **Partition Pruning**: al filtrar `WHERE farmacia_id = 1`, el planificador lee únicamente `fb_frag.venta_este`, descartando las demás particiones.*
> *Complementariamente, configuramos **Replicación Lógica Asíncrona** (`wal_level = logical`) mediante la publicación `pub_farmabarrio_retail` y la suscripción `sub_farmabarrio_replica`, y programamos las 5 funciones/procedimientos PL/pgSQL (`fn_total_ventas_farmacia`, `sp_registrar_entrada_inventario`, `fn_calcular_stock_minimo`, `sp_actualizar_precio_medicamento`, `fn_rotacion_medicamento`), el trigger `trg_auditoria_precio` y el manejo con `SAVEPOINT` en `sp_registrar_venta_con_savepoint`.*
>
> *Doy pase a Nicole Garcia para la capa Oracle XE."*

---

### BLOQUE 3: ORACLE DATABASE XE 21c, RANGE & SEGURIDAD RBAC (03:15 - 04:45)
**Expositora: Nicole Andrea Garcia Espejo (Especialista Oracle XE / PL-SQL & RBAC)**

> *"Gracias, Leonardo. En **Oracle Database XE 21c** ejecutamos en vivo sobre `XEPDB1` el tablespace `TS_FARMABARRIO` y el esquema `FARMABARRIO_OWNER` con 11 tablas base (3,280 filas) y `COMPRA_PARTICIONADA` (500 filas).*
>
> *Aplicamos **Fragmentación Horizontal por RANGE** por `fecha_compra` en tres segmentos verificados en `XEPDB1`: `P_2024` (333 filas), `P_2025` (167 filas) y `P_FUTURO` (0 filas), con 0 diferencias vía `MINUS` y plan `PARTITION RANGE SINGLE` en `DBMS_XPLAN`.*
>
> *Programamos las 5 rutinas PL/SQL (`sp_actualizar_compras_vencidas`, `fn_total_compras_proveedor`, `fn_promedio_compras_mes`, `sp_registrar_pago_proveedor` y `fn_saldo_pendiente_proveedor`), validando en vivo `fn_total_compras_proveedor(1, 2025) = 27,938.4`. En seguridad RBAC creamos los usuarios `FARMA_DBA`, `FARMA_APP` y `FARMA_READONLY`, comprobando en vivo que un `DELETE` con `FARMA_READONLY` arroja `ORA-01031: privilegios insuficientes`.*
>
> *Doy pase a Jorge Matencio para la capa NoSQL."*

---

### BLOQUE 4: CAPA NOSQL: MONGODB & APACHE CASSANDRA (04:45 - 06:15)
**Expositor: Jorge Fabian Matencio Paucar (Especialista NoSQL / MongoDB y Cassandra)**

> *"Gracias, Nicole. En **MongoDB**, definimos `farmabarrio_mongo` con 4 colecciones validadas mediante `$jsonSchema`, 800 documentos válidos (500 en `ventas_historicas` más 300 en `resenas`, `auditoria_eventos` y `logs_marketplace`), 6 índices (incluyendo único sobre `codigo_venta` y multikey sobre `items.medicamento_id`) y un **Replica Set `rs0` de 3 nodos en Docker** sincronizados vía Oplog.*
>
> *En **Apache Cassandra 5.0**, creamos el keyspace `farmabarrio` con `NetworkTopologyStrategy` y **Factor de Replicación 3 (RF=3)**. Almacenamos 800 registros (500 en `ventas_periodo`, 150 en `demanda_medicamento_dia` y 150 en `precios_historicos`). La clave primaria `((farmacia_id), anio_mes, venta_id)` permite acceso directo sin `ALLOW FILTERING`. Completamos con 5 índices SAI (`idx_ventas_canal`, `idx_ventas_estado`, `idx_ventas_codigo`, `idx_demanda_clasificacion`, `idx_precios_usuario`) y 5 UDFs Java (`fn_total_con_igv`, `fn_clasificar_demanda`, `fn_margen_pct`, `fn_total_sin_igv`, `fn_rango_estado`).*
>
> *Doy pase a Dereck Rojas Pérez para Big Data y Respaldos."*

---

### BLOQUE 5: BIG DATA LAKE HADOOP & RESPALDOS REALES (06:15 - 07:45)
**Expositor: Dereck Daniel Rojas Pérez (Especialista Big Data / Hadoop HDFS y Backups)**

> *"Gracias, Jorge. Para analítica masiva sin degradar las cajas operativas, implementamos el **Data Lake sobre Apache Hadoop 3.3+ y Hive** estructurado en zonas Bronze, Silver (Parquet/ORC) y Gold, con 5 tablas externas analíticas (`hdp_analitica_ventas_consolidadas`, `hdp_auditoria_seguridad_global`, `hdp_comportamiento_precios_tiempo`, `hdp_demanda_insatisfecha_regional` y `hdp_evaluacion_proveedores_b2b`), sus 5 consultas HiveQL y el pipeline PySpark `3. Analitica_MapReduce_Spark.py`.*
>
> *En **Respaldos y Backups**, eliminamos todo archivo simulado e integramos en `4. Backups/`: `farmabarrio_postgresql_backup.sql`, exportación binaria real **Oracle Data Pump** `farmabarrio_oracle_full.dmp` (1.24 MB) + `expdp_farmabarrio_owner.log` + `farmabarrio_oracle_backup.sql`, exportaciones JSON/JS de MongoDB (800 docs), snapshots CSV/`schema.cql` de Cassandra (800 filas), scripts de snapshots HDFS y auditoría unificada con `Verificar_Restauracion_Total.sql` y `.ps1`.*
>
> *Doy pase a Maykel Quiñones para el cierre y la demostración en vivo."*

---

# LIVE DEMO EN VIVO (2 MINUTOS - COMANDOS REALES)

1. **PostgreSQL (Partition Pruning real en `fb_frag.venta_este`):**
```sql
EXPLAIN ANALYZE SELECT * FROM fb_frag.venta_particionada WHERE farmacia_id = 1;
```
2. **Oracle XE (Función PL/SQL ejecutada en vivo en `XEPDB1`):**
```sql
SELECT fn_total_compras_proveedor(1, 2025) AS total_comprado FROM DUAL;
-- Retorna: 27938,4
```
3. **MongoDB (Pipeline Analítico sobre campos reales):**
```javascript
db.getSiblingDB('farmabarrio_mongo').ventas_historicas.aggregate([
  { $match: { estado: "completada" } },
  { $group: { _id: "$canal_venta", total_ingresos: { $sum: "$total_venta" }, ordenes: { $sum: 1 } } }
]);
```
4. **Cassandra (Acceso Directo por Partition Key sobre datos reales de `6. Data.cql`):**
```sql
USE farmabarrio;
SELECT farmacia_id, anio_mes, venta_id, codigo_venta, monto_total
FROM farmabarrio.ventas_periodo
WHERE farmacia_id = 10 AND anio_mes = '2026-11' LIMIT 5;
```
5. **Seguridad RBAC (ORA-01031 en Oracle XE / Permission Denied en PostgreSQL):**
```sql
-- Oracle XE conectado como farma_readonly:
DELETE FROM farmabarrio_owner.asiento_contable WHERE ROWNUM = 1;
-- Arroja: ORA-01031: privilegios insuficientes
```
