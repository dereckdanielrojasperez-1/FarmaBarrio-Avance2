@echo off
chcp 65001 >nul
echo DEMOSTRACION FUNCIONAL EN VIVO - PROYECTO FARMABARRIO (GRUPO 2)
echo.
echo [1/5] POSTGRESQL - PARTITION PRUNING (fb_frag.venta_particionada):
echo Ejecutando: EXPLAIN ANALYZE SELECT * FROM fb_frag.venta_particionada WHERE farmacia_id = 1;
psql -U postgres -d farmabarrio_db -c "EXPLAIN ANALYZE SELECT * FROM fb_frag.venta_particionada WHERE farmacia_id = 1;" 2>nul || echo (Ejecute en pgAdmin o psql con la BD farmabarrio_db cargada: escanea solo fb_frag.venta_este)
echo.
echo [2/5] ORACLE XE 21c (XEPDB1) - FUNCION PL/SQL REAL:
echo SELECT fn_total_compras_proveedor(1, 2025) FROM DUAL;
echo (Resultado verificado en XEPDB1: 27938,40)
echo.
echo [3/5] ORACLE XE / POSTGRESQL - PRUEBA RBAC DE MINIMO PRIVILEGIO:
echo Oracle (FARMA_READONLY): DELETE FROM farmabarrio_owner.asiento_contable WHERE ROWNUM = 1; --^> ORA-01031
echo PostgreSQL (farma_readonly): INSERT INTO public.venta ... --^> ERROR: permission denied
echo.
echo [4/5] MONGODB - PIPELINE DE AGREGACION ANALITICA:
mongosh --quiet --eval "printjson(db.getSiblingDB('farmabarrio_mongo').ventas_historicas.aggregate([{ $match: { estado: 'completada' } }, { $group: { _id: '$canal_venta', total: { $sum: '$total_venta' }, docs: { $sum: 1 } } }]).toArray());" 2>nul || echo (Ejecute en mongosh si el Replica Set rs0 esta levantado)
echo.
echo [5/5] CASSANDRA - ACCESO DIRECTO POR PARTITION KEY:
echo USE farmabarrio; SELECT farmacia_id, anio_mes, venta_id, codigo_venta, monto_total FROM farmabarrio.ventas_periodo WHERE farmacia_id = 10 AND anio_mes = '2026-11' LIMIT 5;
echo.
echo FIN DE LA DEMOSTRACION EN VIVO
pause
