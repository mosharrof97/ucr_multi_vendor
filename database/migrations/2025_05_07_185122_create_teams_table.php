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
        Schema::create('teams', function (Blueprint $table) {
            $table->id();
            $table->foreignId('company_id')->constrained('companies')->onUpdate('cascade')->onDelete('cascade');
            $table->string('name');
            $table->string('designation');
            $table->string('phone',15)->unique();
            $table->string('email')->unique();
            $table->string('fca_year')->nullable();
            $table->string('ICAB_membership_no')->nullable();
            $table->text('content')->nullable();
            $table->string('image');
            $table->string('slug');
            $table->boolean('is_active')->default(true);
            $table->integer('status')->default(2)->comment('0 = Draft', '1 = Unpublish', '2 = Published');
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
        Schema::dropIfExists('teams');
    }
};
