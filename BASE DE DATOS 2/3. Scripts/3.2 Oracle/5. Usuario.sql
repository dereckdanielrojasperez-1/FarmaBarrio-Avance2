-- Administración de seguridad, roles y usuarios en Oracle Database XE 21c (XEPDB1)
-- Autor: Nicole Andrea Garcia Espejo (Oracle XE / PL-SQL y Seguridad RBAC)
-- Ejecutar conectado como SYS o SYSTEM en contenedor XEPDB1

ALTER SESSION SET CONTAINER = XEPDB1;

-- 1. Limpieza idempotente de roles y usuarios previos si existiesen
BEGIN
    FOR u IN (SELECT username FROM dba_users WHERE username IN ('FARMA_DBA', 'FARMA_APP', 'FARMA_READONLY')) LOOP
        EXECUTE IMMEDIATE 'DROP USER ' || u.username || ' CASCADE';
    END LOOP;
    FOR r IN (SELECT role FROM dba_roles WHERE role IN ('ROL_FARMA_ADMIN', 'ROL_FARMA_OPERADOR', 'ROL_FARMA_CONSULTA')) LOOP
        EXECUTE IMMEDIATE 'DROP ROLE ' || r.role;
    END LOOP;
END;
/

-- 2. Creación de Roles Institucionales (RBAC)
CREATE ROLE rol_farma_admin;
CREATE ROLE rol_farma_operador;
CREATE ROLE rol_farma_consulta;

GRANT CREATE SESSION, CREATE TABLE, CREATE VIEW, CREATE PROCEDURE, CREATE SEQUENCE, CREATE TRIGGER TO rol_farma_admin;
GRANT CREATE SESSION TO rol_farma_operador;
GRANT CREATE SESSION TO rol_farma_consulta;

-- 3. Creación de Usuarios con Mínimo Privilegio (PoLP) y Cuotas
CREATE USER farma_dba IDENTIFIED BY "FarmaDba2026!"
    DEFAULT TABLESPACE ts_farmabarrio TEMPORARY TABLESPACE TEMP QUOTA UNLIMITED ON ts_farmabarrio;
GRANT rol_farma_admin, DBA TO farma_dba;

CREATE USER farma_app IDENTIFIED BY "FarmaApp2026!"
    DEFAULT TABLESPACE ts_farmabarrio TEMPORARY TABLESPACE TEMP QUOTA 500M ON ts_farmabarrio;
GRANT rol_farma_operador TO farma_app;

GRANT SELECT, INSERT, UPDATE, DELETE ON farmabarrio_owner.compra TO farma_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON farmabarrio_owner.detalle_compra TO farma_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON farmabarrio_owner.pagos_proveedor TO farma_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON farmabarrio_owner.documentos_tributarios TO farma_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON farmabarrio_owner.asiento_contable TO farma_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON farmabarrio_owner.detalle_asiento TO farma_app;
GRANT SELECT ON farmabarrio_owner.proveedor TO farma_app;
GRANT SELECT ON farmabarrio_owner.medicamento_ref TO farma_app;
GRANT SELECT ON farmabarrio_owner.impuestos TO farma_app;
GRANT SELECT ON farmabarrio_owner.centro_costo TO farma_app;
GRANT SELECT ON farmabarrio_owner.cuenta TO farma_app;
GRANT SELECT ON farmabarrio_owner.compra_particionada TO farma_app;

CREATE USER farma_readonly IDENTIFIED BY "FarmaReadOnly2026!"
    DEFAULT TABLESPACE ts_farmabarrio TEMPORARY TABLESPACE TEMP QUOTA 0 ON ts_farmabarrio;
GRANT rol_farma_consulta TO farma_readonly;

GRANT SELECT ON farmabarrio_owner.compra TO farma_readonly;
GRANT SELECT ON farmabarrio_owner.detalle_compra TO farma_readonly;
GRANT SELECT ON farmabarrio_owner.proveedor TO farma_readonly;
GRANT SELECT ON farmabarrio_owner.pagos_proveedor TO farma_readonly;
GRANT SELECT ON farmabarrio_owner.asiento_contable TO farma_readonly;
GRANT SELECT ON farmabarrio_owner.detalle_asiento TO farma_readonly;
GRANT SELECT ON farmabarrio_owner.documentos_tributarios TO farma_readonly;
GRANT SELECT ON farmabarrio_owner.compra_particionada TO farma_readonly;

-- 4. Consulta de verificación de usuarios en catálogo DBA_USERS
SELECT username, account_status, default_tablespace
FROM dba_users
WHERE username IN ('FARMABARRIO_OWNER', 'FARMA_DBA', 'FARMA_APP', 'FARMA_READONLY')
ORDER BY username;

-- 5. Prueba de acceso restringido como farma_readonly (debe fallar con ORA-01031)
-- CONNECT farma_readonly/"FarmaReadOnly2026!"@localhost:1521/XEPDB1
-- SELECT COUNT(*) AS total_asientos FROM farmabarrio_owner.asiento_contable;
-- DELETE FROM farmabarrio_owner.asiento_contable WHERE ROWNUM = 1;
