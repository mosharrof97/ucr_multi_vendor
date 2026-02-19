<?php

use App\Enum\PaymentStatus;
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
        Schema::create('orders', function (Blueprint $table) {
            $table->id();
            $table->foreignId('company_id')->constrained('companies')->onUpdate('cascade')->onDelete('cascade');
            $table->foreignId('event_id')->constrained('events');
            $table->foreignId('ticket_id')->constrained('tickets');
            $table->foreignId('coupon_id')->nullable()->constrained('coupons');
            $table->string('invoice');
            $table->string('firstName');
            $table->string('lastName');
            $table->string('gender');
            $table->date('date_of_birth');
            $table->string('nid')->nullable();
            $table->string('phone');
            $table->string('email');
            $table->string('address');
            $table->string('tshirt');
            $table->string('institute')->nullable();
            $table->string('image')->nullable();
            $table->string('studentId')->nullable();
            $table->string('uploadNID')->nullable();

            $table->decimal('price', 15, 2);
            $table->decimal('discount', 15, 2)->nullable();
            $table->decimal('coupon', 15, 2)->nullable();
            $table->decimal('amount', 15, 2);
            $table->string('bib')->nullable();

            $table->string('slug')->unique();
            $table->boolean('is_active')->default(true);
            $table->boolean('is_seen')->default(true);
            $table->string('status')->default(1);
            $table->enum('payment_status', ['0', '1', '2', '3', '4'])->default('0')->comment('0 = No Payment, 1 = Pending, 2 = Complete, 3 = Incomplete, 4 = Failed');
            // $table->enum('payment_status', array_column(PaymentStatus::cases(), 'value'))->default(PaymentStatus::NO_PAYMENT->value)
            //     ->comment('0 = No Payment, 1 = Pending, 2 = Complete, 3 = Incomplete, 4 = Failed');
            $table->timestamps();
            $table->softDeletes();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('orders');
    }
};
