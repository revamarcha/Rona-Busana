
<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        if (Schema::hasTable('reviews')) {
            return;
        }

        Schema::create('reviews', function (Blueprint $table) {
            $table->id();

            $table->foreignId('user_id')
                ->constrained('users')
                ->restrictOnDelete();

            $table->foreignId('pemesanan_id')
                ->unique()
                ->constrained('pemesanans')
                ->cascadeOnDelete();

            $table->smallInteger('rating');
            $table->text('komentar')->nullable();

            $table->timestamps();

            $table->index('user_id');
        });
    }

    public function down(): void
    {
        // Tidak menghapus tabel untuk melindungi data review yang sudah ada.
    }
};
