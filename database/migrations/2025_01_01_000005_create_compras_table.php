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
        Schema::create('compras', function (Blueprint $table) {
            $table->id();
            $table->unsignedBigInteger('proveedor_id')->nullable();
            $table->unsignedBigInteger('variedad_id');
            $table->date('fecha');
            $table->decimal('cantidad_kg', 10, 2);
            $table->decimal('costo_total', 10, 2);
            $table->decimal('costo_transporte', 10, 2)->default(0);
            $table->timestamps();
            
            $table->foreign('proveedor_id')->references('id')->on('proveedores');
            $table->foreign('variedad_id')->references('id')->on('variedades_papa');
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('compras');
    }
};