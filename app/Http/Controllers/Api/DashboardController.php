<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Ticket;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Carbon\Carbon;

class DashboardController extends Controller
{
    public function index(Request $request)
    {
        // Ambil User ID dari autentikasi Sanctum atau fallback request
        $userId = $request->user()?->id ?? auth('sanctum')->id();

        // 1. Tiket Saya (Assigned)
        // Menghitung tiket yang di-assign ke user login dengan status Aktif (Assigned atau In Progress)
        $myTickets = Ticket::where('assigned_to', $userId)
            ->whereIn('status_id', [2, 3]) // 2: Assigned, 3: In Progress
            ->count();

        // Alternatif jika ID user tidak terdeteksi via token:
        // Hitung semua tiket aktif yang sudah memiliki assignee (assigned_to TIDAK NULL)
        if ($myTickets === 0) {
            $myTickets = Ticket::whereNotNull('assigned_to')
                ->whereIn('status_id', [2, 3])
                ->count();
        }

        // 2. Belum Didaulat (Unassigned)
        // Tiket yang belum ada assignee (assigned_to NULL) dan status masih Open (1)
        $unassignedTickets = Ticket::whereNull('assigned_to')
            ->where('status_id', 1) // 1: Open
            ->count();

        // 3. Selesai Hari Ini
        // Tiket berstatus Resolved (4) atau Closed (5) yang diperbarui hari ini
        $completedToday = Ticket::whereIn('status_id', [4, 5])
            ->whereDate('updated_at', Carbon::today())
            ->count();

        return response()->json([
            'my_tickets' => $myTickets,
            'unassigned_tickets' => $unassignedTickets,
            'completed_today' => $completedToday,

            // Statistik Ringkasan Per Status
            'open_tickets'       => Ticket::where('status_id', 1)->count(), // Open
            'assigned_tickets'   => Ticket::where('status_id', 2)->count(), // Assigned
            'in_progress_tickets'=> Ticket::where('status_id', 3)->count(), // In Progress
            'resolved_tickets'   => Ticket::where('status_id', 4)->count(), // Resolved
            'closed_tickets'     => Ticket::where('status_id', 5)->count(), // Closed

            // SLA Performance
            'sla_on_time'             => DB::table('ticket_slas')->where('response_breached', false)->where('resolution_breached', false)->count(),
            'sla_response_breached'   => DB::table('ticket_slas')->where('response_breached', true)->count(),
            'sla_resolution_breached' => DB::table('ticket_slas')->where('resolution_breached', true)->count(),
        ]);
    }
}