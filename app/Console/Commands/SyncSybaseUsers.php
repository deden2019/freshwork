<?php

namespace App\Console\Commands;

use Illuminate\Console\Command;
use App\Models\SybaseUser;
use App\Models\User; // Model User PostgreSQL bawaan Laravel
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Log;

class SyncSybaseUsers extends Command
{
    // Nama perintah yang nanti diketik di terminal
    protected $signature = 'sync:sybase-users';

    // Deskripsi singkat tentang perintah ini
    protected $description = 'Sinkronisasi data user dari Sybase ke PostgreSQL local';

public function handle()
    {
        $this->info('Mengambil data user dan password dari Sybase...');

        try {
            $sybaseUsers = SybaseUser::all();
            $count = 0;
            $skipped = 0;

            foreach ($sybaseUsers as $sybaseUser) {
                
                $attributes = $sybaseUser->getAttributes();
                
                $id = null;
                $nama = null;
                $password = null;

                foreach ($attributes as $key => $value) {
                    $lowerKey = strtolower(trim($key));
                    if ($lowerKey === 'id') $id = $value;
                    if ($lowerKey === 'nama') $nama = $value;
                    if ($lowerKey === 'password') $password = $value;
                }

                if (empty($id) || empty($nama)) {
                    $skipped++;
                    continue;
                }

                $securePassword = Hash::make($password ?? '');
// Bersihkan ID dari spasi untuk dijadikan acuan email yang unik
                $cleanId = strtolower(preg_replace('/\s+/', '', $id));

                User::updateOrInsert(
                    [
                        'employee_number' => $id
                    ],
                    [
                        'full_name'     => $nama,
                        // Menambahkan string unik atau acak kecil di belakang email jika dikhawatirkan kembar, 
                        // atau biarkan menggunakan cleanId jika ID di Sybase sudah pasti unik per baris
                        'email'         => $cleanId . '_' . rand(100, 999) . '@sybase.local',
                        'password_hash' => $securePassword,
                        'is_active'     => true,
                        'updated_at'    => now(),
                        'created_at'    => now(),
                    ]
                );

                $count++;
            }

            $this->info("Sukses! Sebanyak {$count} user & password berhasil disinkronkan. ({$skipped} data dilewati).");
        } catch (\Exception $e) {
            $this->error('Gagal melakukan sinkronisasi: ' . $e->getMessage());
            Log::error('Sync Sybase Error: ' . $e->getMessage());
        }
    }
}