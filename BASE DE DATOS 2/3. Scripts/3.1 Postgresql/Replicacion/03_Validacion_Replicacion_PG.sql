-- Validación y Monitoreo de Replicación Lógica en PostgreSQL 18
-- Ejecutar en nodo publicador para inspeccionar slots y retraso (lag)

SELECT slot_name, plugin, slot_type, active, restart_lsn, confirmed_flush_lsn
FROM pg_replication_slots;

SELECT client_addr, state, sent_lsn, write_lsn, flush_lsn, replay_lsn, sync_state
FROM pg_stat_replication;
