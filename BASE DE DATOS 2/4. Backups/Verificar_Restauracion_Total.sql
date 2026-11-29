-- Script de Auditoría y Verificación de Restauración (PostgreSQL 18 y Oracle XE 21c)
-- Consulta únicamente tablas, particiones y esquemas reales del proyecto FarmaBarrio

-- 1. VERIFICACIÓN EN POSTGRESQL (farmabarrio_db)
\c farmabarrio_db;

SELECT '1. PG: categoria' AS entidad, count(*) AS total_registros FROM public.categoria
UNION ALL SELECT '2. PG: marca', count(*) FROM public.marca
UNION ALL SELECT '3. PG: laboratorio', count(*) FROM public.laboratorio
UNION ALL SELECT '4. PG: medicamento', count(*) FROM public.medicamento
UNION ALL SELECT '5. PG: farmacia', count(*) FROM public.farmacia
UNION ALL SELECT '6. PG: inventario', count(*) FROM public.inventario
UNION ALL SELECT '7. PG: movimiento_inventario', count(*) FROM public.movimiento_inventario
UNION ALL SELECT '8. PG: cliente', count(*) FROM public.cliente
UNION ALL SELECT '9. PG: empleado', count(*) FROM public.empleado
UNION ALL SELECT '10. PG: venta', count(*) FROM public.venta
UNION ALL SELECT '11. PG: detalle_venta', count(*) FROM public.detalle_venta
UNION ALL SELECT '12. PG PART: fb_frag.venta_particionada', count(*) FROM fb_frag.venta_particionada
UNION ALL SELECT '    -> venta_norte (2,3,6,10)', count(*) FROM fb_frag.venta_norte
UNION ALL SELECT '    -> venta_este (1,4,8)', count(*) FROM fb_frag.venta_este
UNION ALL SELECT '    -> venta_sur (5,7,9)', count(*) FROM fb_frag.venta_sur
UNION ALL SELECT '    -> venta_otros (DEFAULT)', count(*) FROM fb_frag.venta_otros;

-- 2. VERIFICACIÓN EN ORACLE DATABASE XE (FARMABARRIO_OWNER en XEPDB1)
/*
SELECT '1. ORA: PROVEEDOR' AS entidad, COUNT(*) AS total FROM proveedor
UNION ALL SELECT '2. ORA: MEDICAMENTO_REF', COUNT(*) FROM medicamento_ref
UNION ALL SELECT '3. ORA: COMPRA', COUNT(*) FROM compra
UNION ALL SELECT '4. ORA: DETALLE_COMPRA', COUNT(*) FROM detalle_compra
UNION ALL SELECT '5. ORA: PAGOS_PROVEEDOR', COUNT(*) FROM pagos_proveedor
UNION ALL SELECT '6. ORA: DOCUMENTOS_TRIBUTARIOS', COUNT(*) FROM documentos_tributarios
UNION ALL SELECT '7. ORA: IMPUESTOS', COUNT(*) FROM impuestos
UNION ALL SELECT '8. ORA: CENTRO_COSTO', COUNT(*) FROM centro_costo
UNION ALL SELECT '9. ORA: CUENTA', COUNT(*) FROM cuenta
UNION ALL SELECT '10. ORA: ASIENTO_CONTABLE', COUNT(*) FROM asiento_contable
UNION ALL SELECT '11. ORA: DETALLE_ASIENTO', COUNT(*) FROM detalle_asiento
UNION ALL SELECT '12. ORA PART: COMPRA_PARTICIONADA', COUNT(*) FROM compra_particionada
UNION ALL SELECT '    -> P_2024', COUNT(*) FROM compra_particionada PARTITION (p_2024)
UNION ALL SELECT '    -> P_2025', COUNT(*) FROM compra_particionada PARTITION (p_2025)
UNION ALL SELECT '    -> P_FUTURO', COUNT(*) FROM compra_particionada PARTITION (p_futuro);
*/
