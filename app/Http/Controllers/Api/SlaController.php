<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class SlaController extends Controller
{
    // 1. Ambil data SLA
    public function index()
    {
        try {
            $slas = DB::table('slas')
                ->select(
                    'id',
                    'name as priority_name',
                    // Konversi menit dari DB ke jam untuk UI Next.js
                    DB::raw('ROUND(response_time_minutes / 60.0, 2) as response_time_hours'),
                    DB::raw('ROUND(resolution_time_minutes / 60.0, 2) as resolution_time_hours'),
                    'response_time_minutes',
                    'resolution_time_minutes',
                    'created_at'
                )
                ->orderBy('id', 'asc')
                ->get();

            return response()->json([
                'status' => 'success',
                'data'   => $slas
            ], 200);

        } catch (\Exception $e) {
            return response()->json([
                'status'  => 'error',
                'message' => 'Gagal mengambil data SLA: ' . $e->getMessage()
            ], 500);
        }
    }

    // 2. Tambah Data SLA Baru
    public function store(Request $request)
    {
        $request->validate([
            'priority_name'         => 'required|string|max:100',
            'response_time_hours'   => 'required|numeric|min:0',
            'resolution_time_hours' => 'required|numeric|min:0',
        ]);

        try {
            $id = DB::table('slas')->insertGetId([
                'name'                    => $request->priority_name,
                'response_time_minutes'   => (int) round($request->response_time_hours * 60),
                'resolution_time_minutes' => (int) round($request->resolution_time_hours * 60),
                'created_at'              => now(),
            ]);

            return response()->json([
                'status'  => 'success',
                'message' => 'SLA baru berhasil ditambahkan',
                'id'      => $id
            ], 201);
        } catch (\Exception $e) {
            return response()->json(['status' => 'error', 'message' => $e->getMessage()], 500);
        }
    }

    // 2. Update durasi SLA
    public function update(Request $request, $id)
    {
        $request->validate([
            'response_time_hours'   => 'required|numeric|min:0',
            'resolution_time_hours' => 'required|numeric|min:0',
        ]);

        try {
            // Konversi dari jam (UI Frontend) kembali ke menit untuk simpan di DB
            $responseTimeMinutes = (int) round($request->response_time_hours * 60);
            $resolutionTimeMinutes = (int) round($request->resolution_time_hours * 60);

            DB::table('slas')->where('id', $id)->update([
                'response_time_minutes'   => $responseTimeMinutes,
                'resolution_time_minutes' => $resolutionTimeMinutes,
            ]);

            return response()->json([
                'status'  => 'success',
                'message' => 'Konfigurasi SLA berhasil diperbarui'
            ], 200);

        } catch (\Exception $e) {
            return response()->json([
                'status'  => 'error',
                'message' => 'Gagal update SLA: ' . $e->getMessage()
            ], 500);
        }
    }
}