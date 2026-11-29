-- Consultas Analíticas HiveQL sobre las 5 Tablas Externas del Data Lake (Apache Hadoop / Hive)
-- Cada integrante participa con una consulta analítica estratégica de negocio

USE farmabarrio_datalake;

-- 1. Autor: Quiñones Diego, Maykel Piero (Ingresos consolidados por región y canal)
SELECT region_geografica, canal_venta, COUNT(*) AS transacciones, ROUND(SUM(monto_total), 2) AS ingreso_total
FROM hdp_analitica_ventas_consolidadas
GROUP BY region_geografica, canal_venta
ORDER BY ingreso_total DESC;

-- 2. Autor: Wong Villanueva, Leonardo Josué (Auditoría de accesos denegados por motor)
SELECT motor_origen, usuario_db, COUNT(*) AS intentos_denegados
FROM hdp_auditoria_seguridad_global
WHERE resultado_seguridad = 'DENIED'
GROUP BY motor_origen, usuario_db
ORDER BY intentos_denegados DESC;

-- 3. Autor: Garcia Espejo, Nicole Andrea (Ranking de cumplimiento OTIF de proveedores B2B)
SELECT proveedor_id, razon_social, total_ordenes_compra, tasa_cumplimiento_otif_pct, calificacion_scoring
FROM hdp_evaluacion_proveedores_b2b
ORDER BY tasa_cumplimiento_otif_pct DESC, monto_facturado_acumulado DESC;

-- 4. Autor: Matencio Paucar, Jorge Fabian (Variación e inflación mensual de precios por laboratorio)
SELECT laboratorio, periodo_mes, ROUND(AVG(variacion_mensual_pct), 2) AS var_promedio_pct, ROUND(AVG(indice_inflacion_medica), 2) AS indice_inflacion
FROM hdp_comportamiento_precios_tiempo
GROUP BY laboratorio, periodo_mes
ORDER BY periodo_mes DESC, var_promedio_pct DESC;

-- 5. Autor: Rojas Pérez, Dereck Daniel (Departamentos con mayor impacto por demanda insatisfecha)
SELECT region, departamento, SUM(unidades_insatisfechas) AS deficit_unidades, ROUND(SUM(impacto_economico_estimado), 2) AS perdida_estimada
FROM hdp_demanda_insatisfecha_regional
WHERE prioridad_reabastecimiento IN ('ALTA', 'CRITICA')
GROUP BY region, departamento
ORDER BY perdida_estimada DESC;
