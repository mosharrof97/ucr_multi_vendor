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
        Schema::create('payment_infos', function (Blueprint $table) {
            $table->id();
            $table->foreignId('payment_id')->constrained()->cascadeOnDelete();

            $table->string('tran_id')->nullable();
            $table->string('bank_tran_id')->nullable();
            $table->string('val_id')->nullable();

            $table->decimal('amount', 10, 2)->nullable();
            $table->decimal('store_amount', 10, 2)->nullable();
            $table->string('currency')->nullable();

            $table->string('cus_name')->nullable();
            $table->string('cus_email')->nullable();
            $table->string('cus_phone')->nullable();
            $table->text('cus_add1')->nullable();

            $table->string('card_type')->nullable();
            $table->string('card_brand')->nullable();
            $table->string('card_issuer')->nullable();
            $table->string('card_issuer_country')->nullable();
            $table->string('card_no')->nullable();

            $table->string('risk_level')->nullable();
            $table->string('risk_title')->nullable();

            $table->string('status')->nullable();
            $table->string('status_message')->nullable();

            $table->timestamp('validated_at')->nullable();

            $table->json('raw')->nullable();
            $table->string('slug')->unique();

            $table->timestamps();

        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('payment_infos');
    }
};
