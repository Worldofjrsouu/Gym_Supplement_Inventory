<?php

require __DIR__ . '/../vendor/autoload.php';
$app = require __DIR__ . '/../bootstrap/app.php';
$kernel = $app->make(Illuminate\Contracts\Console\Kernel::class);
$kernel->bootstrap();

use Illuminate\Support\Facades\DB;

$tables = DB::select('SHOW TABLES');
$dbName = config('database.connections.mysql.database');
$key = 'Tables_in_' . $dbName;

$sql = "-- Database Backup: " . $dbName . "\n-- Generated: " . date('Y-m-d H:i:s') . "\n\nSET FOREIGN_KEY_CHECKS=0;\n\n";

foreach ($tables as $tableObj) {
    $table = $tableObj->$key;
    $create = DB::select("SHOW CREATE TABLE `{$table}`")[0]->{'Create Table'};
    $sql .= "DROP TABLE IF EXISTS `{$table}`;\n" . $create . ";\n\n";

    $rows = DB::table($table)->get();
    if ($rows->count() > 0) {
        foreach ($rows as $row) {
            $fields = [];
            $values = [];
            foreach ((array)$row as $col => $val) {
                $fields[] = "`{$col}`";
                $values[] = is_null($val) ? 'NULL' : DB::getPdo()->quote($val);
            }
            $sql .= "INSERT INTO `{$table}` (" . implode(', ', $fields) . ") VALUES (" . implode(', ', $values) . ");\n";
        }
        $sql .= "\n";
    }
}
$sql .= "SET FOREIGN_KEY_CHECKS=1;\n";

$outPath = __DIR__ . '/pre_audit_fix_backup_20261128/database_backup.sql';
file_put_contents($outPath, $sql);
echo "SUCCESS: Database backup written to {$outPath}. Bytes: " . strlen($sql) . ", Tables: " . count($tables) . PHP_EOL;
