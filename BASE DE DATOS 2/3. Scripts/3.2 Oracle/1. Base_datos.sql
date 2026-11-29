-- Creación de Tablespace y Esquema Propietario en Oracle XE 21c
-- Servicio: XEPDB1 | Esquema: FARMABARRIO_OWNER

ALTER SESSION SET CONTAINER = XEPDB1;

DECLARE
    v_cnt NUMBER;
    v_dir VARCHAR2(500);
BEGIN
    SELECT COUNT(*) INTO v_cnt FROM dba_tablespaces WHERE tablespace_name = 'TS_FARMABARRIO';
    IF v_cnt = 0 THEN
        SELECT SUBSTR(file_name, 1, INSTR(file_name, '\', -1)) INTO v_dir
        FROM dba_data_files WHERE tablespace_name = 'SYSTEM' AND ROWNUM = 1;
        IF v_dir IS NULL THEN
            v_dir := '';
        END IF;
        EXECUTE IMMEDIATE 'CREATE TABLESPACE ts_farmabarrio DATAFILE ''' || v_dir || 'ts_farmabarrio.dbf'' SIZE 100M AUTOEXTEND ON NEXT 50M MAXSIZE 2G EXTENT MANAGEMENT LOCAL AUTOALLOCATE SEGMENT SPACE MANAGEMENT AUTO';
    END IF;
END;
/

DECLARE
    v_cnt NUMBER;
BEGIN
    SELECT COUNT(*) INTO v_cnt FROM dba_users WHERE username = 'FARMABARRIO_OWNER';
    IF v_cnt > 0 THEN
        EXECUTE IMMEDIATE 'DROP USER farmabarrio_owner CASCADE';
    END IF;
END;
/

CREATE USER farmabarrio_owner IDENTIFIED BY "FarmaBarrio2026#"
    DEFAULT TABLESPACE ts_farmabarrio
    TEMPORARY TABLESPACE temp
    QUOTA UNLIMITED ON ts_farmabarrio;

GRANT CONNECT, RESOURCE TO farmabarrio_owner;
GRANT CREATE VIEW, CREATE PROCEDURE, CREATE SEQUENCE, CREATE SYNONYM, CREATE TABLE TO farmabarrio_owner;
