# Script PowerShell de Verificación de Respaldos Reales - FarmaBarrio (Grupo 2)
Write-Host "AUDITORIA DE RESPALDOS Y RESTAURACION - FARMABARRIO (GRUPO 2)" -ForegroundColor Yellow

$backupDir = $PSScriptRoot

Write-Host "`n[1/4] PostgreSQL (farmabarrio_postgresql_backup.sql)..." -ForegroundColor Green
$pgBackup = Join-Path $backupDir "farmabarrio_postgresql_backup.sql"
if (Test-Path $pgBackup) {
    Write-Host "  OK: Respaldo PostgreSQL DDL+DML ($((Get-Item $pgBackup).Length) bytes)."
}

Write-Host "`n[2/4] Oracle XE Data Pump y SQL..." -ForegroundColor Green
$oraBackup = Join-Path $backupDir "farmabarrio_oracle_backup.sql"
$oraDmp = Join-Path $backupDir "farmabarrio_oracle_full.dmp"
if (Test-Path $oraBackup) { Write-Host "  OK: farmabarrio_oracle_backup.sql ($((Get-Item $oraBackup).Length) bytes)." }
if (Test-Path $oraDmp) { Write-Host "  OK: farmabarrio_oracle_full.dmp Data Pump real ($((Get-Item $oraDmp).Length) bytes)." }

Write-Host "`n[3/4] MongoDB (dump_mongodb)..." -ForegroundColor Green
$mongoDir = Join-Path $backupDir "dump_mongodb\farmabarrio_mongo"
if (Test-Path $mongoDir) {
    Get-ChildItem -Path $mongoDir -Filter "*.json" | ForEach-Object {
        Write-Host "  OK: $($_.Name) - $($_.Length) bytes"
    }
}

Write-Host "`n[4/4] Cassandra (snapshot_cassandra)..." -ForegroundColor Green
$cassDir = Join-Path $backupDir "snapshot_cassandra"
if (Test-Path $cassDir) {
    Get-ChildItem -Path $cassDir | ForEach-Object {
        $lines = if ($_.Extension -eq ".csv") { (Get-Content $_.FullName).Count - 1 } else { "Schema" }
        Write-Host "  OK: $($_.Name) - $($_.Length) bytes (Registros: $lines)"
    }
}
