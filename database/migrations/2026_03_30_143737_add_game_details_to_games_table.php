<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        Schema::table('games', function (Blueprint $table) {
            $table->text('info')->nullable()->after('title');
            $table->string('images')->nullable()->after('image_path');
            $table->string('file_size_mb')->nullable()->after('images');
            $table->string('download_link')->nullable()->after('file_size_mb');
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::table('games', function (Blueprint $table) {
            $table->dropColumn(['info', 'images', 'file_size_mb', 'download_link']);
        });
    }
};
