-- Procedimientos de respaldo lógico y restauración en PostgreSQL 18
-- Comandos CLI para pg_dump y psql con verificación sobre tablas y particiones reales

-- 1. Respaldo lógico completo en texto SQL (ubicado en 4. Backups\farmabarrio_postgresql_backup.sql)
-- pg_dump -U postgres -h localhost -d farmabarrio_db --clean --if-exists -f "..\..\4. Backups\farmabarrio_postgresql_backup.sql"

-- 2. Respaldo binario comprimido custom para contingencia
-- pg_dump -U postgres -h localhost -F c -b -v -f "..\..\4. Backups\farmabarrio_pg_custom.backup" farmabarrio_db

-- 3. Restauración en base de datos de contingencia
-- createdb -U postgres farmabarrio_restored
-- psql -U postgres -d farmabarrio_restored -f "..\..\4. Backups\farmabarrio_postgresql_backup.sql"

-- 4. Verificación de integridad y conteo real post-restauración (11 tablas base + auditoría + particiones)
SELECT 'categoria' AS objeto, COUNT(*) AS filas FROM public.categoria
UNION ALL SELECT 'marca', COUNT(*) FROM public.marca
UNION ALL SELECT 'laboratorio', COUNT(*) FROM public.laboratorio
UNION ALL SELECT 'medicamento', COUNT(*) FROM public.medicamento
UNION ALL SELECT 'farmacia', COUNT(*) FROM public.farmacia
UNION ALL SELECT 'inventario', COUNT(*) FROM public.inventario
UNION ALL SELECT 'movimiento_inventario', COUNT(*) FROM public.movimiento_inventario
UNION ALL SELECT 'cliente', COUNT(*) FROM public.cliente
UNION ALL SELECT 'empleado', COUNT(*) FROM public.empleado
UNION ALL SELECT 'venta', COUNT(*) FROM public.venta
UNION ALL SELECT 'detalle_venta', COUNT(*) FROM public.detalle_venta
UNION ALL SELECT 'fb_frag.venta_particionada', COUNT(*) FROM fb_frag.venta_particionada
UNION ALL SELECT 'fb_frag.venta_norte', COUNT(*) FROM fb_frag.venta_norte
UNION ALL SELECT 'fb_frag.venta_este', COUNT(*) FROM fb_frag.venta_este
UNION ALL SELECT 'fb_frag.venta_sur', COUNT(*) FROM fb_frag.venta_sur
UNION ALL SELECT 'fb_frag.venta_otros', COUNT(*) FROM fb_frag.venta_otros;
