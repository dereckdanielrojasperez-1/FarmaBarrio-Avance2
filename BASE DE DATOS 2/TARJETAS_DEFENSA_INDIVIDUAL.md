# TARJETAS DE DEFENSA INDIVIDUAL — GRUPO 2 (FARMABARRIO)

## 1. Quiñones Diego, Maykel Piero (Líder / Arquitectura Global)
- **Objeto Propio en PostgreSQL:** `fn_total_ventas_farmacia`, `sp_registrar_venta_con_savepoint` e índice `idx_inventario_medicamento_farmacia`
- **Objeto Propio en MongoDB:** Índice único `idx_codigo_venta_unique` en `ventas_historicas` y Pipeline 1 de facturación
- **Objeto Propio en Cassandra / Hadoop:** Índice SAI `idx_ventas_canal`, UDF `fn_total_con_igv` y Consulta HiveQL #1 (`hdp_analitica_ventas_consolidadas`)
- **Pregunta clave:** *"¿Cómo justificas 5 motores?"* -> Desacoplamiento por patrón de acceso: ACID transaccional (PostgreSQL/Oracle), flexibilidad documental con subdocumentos `items[]` (MongoDB), series de tiempo de alta escritura (Cassandra) y analítica OLAP columnar Parquet/ORC (Hadoop).

## 2. Wong Villanueva, Leonardo Josué (PostgreSQL / Fragmentación y Replicación)
- **Objeto Propio en PostgreSQL:** `sp_registrar_entrada_inventario`, `trg_auditoria_precio`, esquema `fb_frag.venta_particionada` (LIST: `venta_norte`, `venta_este`, `venta_sur`, `venta_otros`), índice `idx_venta_fecha` y **Replicación Lógica** (`pub_farmabarrio_retail` / `sub_farmabarrio_replica`)
- **Objeto Propio en Oracle / MongoDB / Cassandra:** `fn_total_compras_proveedor`, índice `idx_ventas_farmacia_fecha`, índice SAI `idx_ventas_estado` y UDF `fn_clasificar_demanda`
- **Pregunta clave:** *"¿Por qué LIST y no HASH?"* -> Porque las consultas barriales filtran por `farmacia_id`. LIST agrupa boticas por macrozona de Lima habilitando Partition Pruning geográfico directo, mientras HASH dispersaría una misma farmacia entre particiones.

## 3. Garcia Espejo, Nicole Andrea (Oracle XE / PL-SQL & RBAC)
- **Objeto Propio en Oracle XE:** `COMPRA_PARTICIONADA` (RANGE: `P_2024`, `P_2025`, `P_FUTURO`), `fn_promedio_compras_mes`, `idx_pago_proveedor` y usuarios RBAC (`FARMABARRIO_OWNER`, `FARMA_DBA`, `FARMA_APP`, `FARMA_READONLY` con prueba `ORA-01031`)
- **Objeto Propio en PostgreSQL / Mongo / Cassandra:** `fn_calcular_stock_minimo`, `idx_medicamento_nombre`, `idx_ventas_items_medicamento`, SAI `idx_ventas_codigo` y UDF `fn_margen_pct`
- **Pregunta clave:** *"¿Cómo evitas rechazo de compras en 2026?"* -> Con la partición de desborde `P_FUTURO VALUES LESS THAN (MAXVALUE)` y mantenimiento `ALTER TABLE ... SPLIT PARTITION P_FUTURO` sin tiempo de inactividad.

## 4. Matencio Paucar, Jorge Fabian (NoSQL / MongoDB y Cassandra)
- **Objeto Propio en MongoDB:** 4 colecciones con `$jsonSchema`, 800 documentos válidos, Replica Set `rs0` (3 nodos Docker), Pipeline 4 (`resenas`) e índice `idx_resenas_farmacia_calificacion`
- **Objeto Propio en Cassandra:** Keyspace `farmabarrio` (`NetworkTopologyStrategy`, RF=3), 3 tablas time-series, índice SAI `idx_demanda_clasificacion` y UDF `fn_total_sin_igv`
- **Pregunta clave:** *"¿Qué pasa si cae un nodo en Cassandra RF=3?"* -> Con `CONSISTENCY QUORUM` (2/3 nodos) o `ONE` sigue operando sin caída; al volver el nodo recuperado sincroniza escrituras faltantes mediante Hinted Handoff y repair.

## 5. Rojas Pérez, Dereck Daniel (Big Data / Hadoop HDFS y Backups)
- **Objeto Propio en Hadoop:** Las 5 tablas externas Hive (`#32` a `#36` en `farmabarrio_datalake`), `2. Ingestion_DataLake.sh`, `3. Analitica_MapReduce_Spark.py`, `4. Backups_HDFS_Snapshot.sh` y Consulta HiveQL #5
- **Objeto Propio en Oracle / PostgreSQL / Cassandra:** `fn_rotacion_medicamento`, `fn_saldo_pendiente_proveedor`, SAI `idx_precios_usuario`, UDF `fn_rango_estado` y suite integral en `4. Backups/` (`farmabarrio_postgresql_backup.sql`, exportación real `farmabarrio_oracle_full.dmp`, Mongo JSON, Cassandra CSV/snapshot y `Verificar_Restauracion_Total.*`)
- **Pregunta clave:** *"¿Por qué no hacer analítica directa en PostgreSQL?"* -> Para proteger los IOPS y memoria de las cajas de venta en boticas; Hadoop/Hive separa OLTP de OLAP usando Parquet y ORC.
