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
        Schema::create('abouts', function (Blueprint $table) {
            $table->id();
            $table->string('title')->nullable();
            $table->string('sub_title', 50)->nullable();
            $table->string('card_1', 100)->nullable();
            $table->string('card_2', 100)->nullable();
            $table->text('meta_title', 500)->nullable();
            $table->text('desc',3000);
            $table->string('image')->nullable();
            $table->boolean('is_active')->default(true);
            $table->integer('status')->default(0);
            $table->foreignId('created_by')->constrained('users');
            $table->foreignId('updated_by')->constrained('users');
            $table->timestamps();
            $table->softDeletes();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('abouts');
    }
};
