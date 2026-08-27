<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\SybaseUser; // Menggunakan model khusus Sybase
use Illuminate\Http\Request;
    use App\Models\User; // atau model user Sybase Anda
use Illuminate\Support\Facades\Hash;


class SybaseUserController extends Controller
{

public function login(Request $request)
{
    $request->validate([
        'id' => 'required|string', // Bisa berupa email (Postgres) atau ID (Sybase)
        'password' => 'required|string',
    ]);

    $loginInput = $request->id;

  // --- SKENARIO 1: Jika input berupa email, cek ke PostgreSQL ---
    if (filter_var($loginInput, FILTER_VALIDATE_EMAIL)) {
        $user = User::where('email', $loginInput)->get()->first();

        if ($user) {
            // Ubah $user->password menjadi $user->password_hash
            $isPasswordValid = Hash::check($request->password, $user->password_hash) || ($user->password_hash === $request->password);

            if ($isPasswordValid) {
                $token = $user->createToken('postgres-token')->plainTextToken;

                return response()->json([
                    'status' => 'success',
                    'message' => 'Login PostgreSQL berhasil',
                    'token' => $token,
                    'data' => [
                        'id' => $user->id,
                        'name' => $user->full_name,
                        'full_name' => $user->full_name,
                        'nama' => $user->full_name,
                        'role_id' => $user->role_id ?? 5,
                    ]
                ]);
            }
        }
    }
    // --- SKENARIO 2: Cek ke Database Sybase ---
    // (Mengecek berdasarkan ID dan password teks biasa / sesuai skema Sybase Anda)
    // --- SKENARIO 2: Cek ke Database Sybase ---
    $sybaseUser = SybaseUser::where('id', $loginInput)
                            ->where('password', $request->password)
                            ->get() // Gunakan get() terlebih dahulu
                            ->first(); // Ambil data pertama dari hasil collection

    if ($sybaseUser) {
        // Buat token manual khusus Sybase
        $token = 'sybase-token-' . base64_encode($sybaseUser->id . '-' . time());
        
        // Membersihkan enkoding nama dari Sybase
        $namaClean = mb_convert_encoding($sybaseUser->nama, 'UTF-8', 'UTF-8, ISO-8859-1, Windows-1252');

        return response()->json([
            'status' => 'success',
            'message' => 'Login Sybase berhasil',
            'token' => $token,
            'data' => [
                'id' => $sybaseUser->id,
                'nama' => $namaClean,
                'name' => $namaClean,
                'full_name' => $namaClean,
                'level' => 3,       // Ubah level jadi 3 (atau angka lain yang merepresentasikan user biasa)
                'role_id' => 5,
                'department_id' => $sybaseUser->department_id ?? 1,
            ]
        ]);
    }

    // Jika keduanya gagal
    return response()->json([
        'status' => 'error',
        'message' => 'ID, Email, atau Password salah'
    ], 401);
}
    // 1. Get All Users dari Sybase (Read-Only & UTF-8 Safe)
    public function index(Request $request)
    {
        // Ambil data dari database Sybase dengan batasan kolom tertentu
        $users = SybaseUser::select('id', 'nama', 'password')->get();

        // Bersihkan karakter agar valid UTF-8
        $cleanedData = array_map(function ($item) {
            $row = is_object($item) ? $item->toArray() : $item;
            
            foreach ($row as $key => $value) {
                if (is_string($value)) {
                    // Paksa konversi string ke UTF-8 yang aman
                    $row[$key] = mb_convert_encoding($value, 'UTF-8', 'UTF-8, ISO-8859-1, Windows-1252');
                }
            }
            return $row;
        }, $users->toArray());

        return response()->json([
            'status' => 'success',
            'data' => $cleanedData
        ]);
    }

 
}