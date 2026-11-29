-- Procedimientos de respaldo lógico y físico en Oracle XE 21c (Data Pump y SQL)
-- Comandos expdp / impdp y verificación de integridad del esquema FARMABARRIO_OWNER

-- 1. Configuración del directorio Data Pump (ejecutar como SYS/SYSTEM en XEPDB1)
-- ALTER SESSION SET CONTAINER = XEPDB1;
-- CREATE OR REPLACE DIRECTORY dpump_farmabarrio AS 'C:\Users\Computecno\Documents\Bd2\BASE DE DATOS 2\4. Backups';
-- GRANT READ, WRITE ON DIRECTORY dpump_farmabarrio TO farmabarrio_owner, SYSTEM;

-- 2. Exportación binaria completa Data Pump hacia 4. Backups\farmabarrio_oracle_full.dmp
-- expdp SYSTEM/<password>@localhost:1521/XEPDB1 schemas=FARMABARRIO_OWNER directory=dpump_farmabarrio dumpfile=farmabarrio_oracle_full.dmp logfile=expdp_farmabarrio.log reuse_dumpfiles=YES

-- 3. Restauración en esquema de prueba para validar recuperación
-- impdp SYSTEM/<password>@localhost:1521/XEPDB1 directory=dpump_farmabarrio dumpfile=farmabarrio_oracle_full.dmp remap_schema=FARMABARRIO_OWNER:FARMABARRIO_TEST logfile=impdp_farmabarrio.log

-- 4. Verificación de consistencia y particiones post-restauración (conectado como FARMABARRIO_OWNER)
SELECT table_name, partitioned FROM user_tables ORDER BY table_name;
SELECT partition_name, partition_position FROM user_tab_partitions WHERE table_name = 'COMPRA_PARTICIONADA' ORDER BY partition_position;
