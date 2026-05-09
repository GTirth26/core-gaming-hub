<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('comments', function (Blueprint $row) {
            $row->id();
            $row->foreignId('game_id')->constrained()->onDelete('cascade');
            $row->foreignId('user_id')->nullable()->constrained()->onDelete('set null');
            $row->string('name');
            $row->string('email')->nullable();
            $row->text('comment');
            $row->integer('rating')->default(5);
            $row->timestamps();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('comments');
    }
};
