<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Support\Facades\DB;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        match (DB::getDriverName()) {
            'mysql' => DB::statement('ALTER TABLE smartphones MODIFY harga DECIMAL(15, 2) NOT NULL'),
            'pgsql' => DB::statement('ALTER TABLE smartphones ALTER COLUMN harga TYPE DECIMAL(15, 2) USING harga::numeric(15, 2)'),
            default => null,
        };
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        match (DB::getDriverName()) {
            'mysql' => DB::statement('ALTER TABLE smartphones MODIFY harga FLOAT NOT NULL'),
            'pgsql' => DB::statement('ALTER TABLE smartphones ALTER COLUMN harga TYPE DOUBLE PRECISION USING harga::double precision'),
            default => null,
        };
    }
};
