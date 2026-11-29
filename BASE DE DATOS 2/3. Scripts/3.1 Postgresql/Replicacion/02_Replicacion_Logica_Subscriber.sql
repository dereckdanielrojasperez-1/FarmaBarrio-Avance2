-- Replicación Lógica Asíncrona (Nodo Suscriptor / Réplica de Reportes) - PostgreSQL 18
-- Ejecutar en instancia secundaria (puerto 5433) tras crear tablas con 2. Tablas.sql
-- Autor: Leonardo Josué Wong Villanueva

DROP SUBSCRIPTION IF EXISTS sub_farmabarrio_replica;
CREATE SUBSCRIPTION sub_farmabarrio_replica
    CONNECTION 'host=localhost port=5432 dbname=farmabarrio_db user=farma_dba password=FarmaDba2026!'
    PUBLICATION pub_farmabarrio_retail
    WITH (copy_data = true, enabled = true);

-- Verificar estado de suscripción en nodo réplica
SELECT subname, subenabled, subpublications FROM pg_subscription;
