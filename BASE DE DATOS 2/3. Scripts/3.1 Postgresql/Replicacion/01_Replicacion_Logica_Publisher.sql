-- Replicación Lógica Asíncrona (Nodo Publicador) - PostgreSQL 18
-- Requiere wal_level = logical en postgresql.conf
-- Autor: Leonardo Josué Wong Villanueva (PostgreSQL / Fragmentación y Replicación)

-- Verificar configuración de WAL lógico
SHOW wal_level;

-- Crear publicación para replicación de tablas transaccionales críticas
DROP PUBLICATION IF EXISTS pub_farmabarrio_retail;
CREATE PUBLICATION pub_farmabarrio_retail FOR TABLE
    public.categoria,
    public.marca,
    public.laboratorio,
    public.medicamento,
    public.farmacia,
    public.inventario,
    public.cliente,
    public.venta,
    public.detalle_venta;

-- Confirmar publicación y tablas incluidas
SELECT pubname, puballtables, pubinsert, pubupdate, pubdelete FROM pg_publication;
SELECT pubname, schemaname, tablename FROM pg_publication_tables WHERE pubname = 'pub_farmabarrio_retail';
