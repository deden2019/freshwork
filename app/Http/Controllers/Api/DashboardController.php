<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Ticket;
use App\Models\TicketCategory;
use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Carbon\Carbon;

class DashboardController extends Controller
{
    public function index(Request $request)
    {
        $userId = $request->user()?->id ?? auth('sanctum')->id();

        // 1. Tiket Saya (Assigned)
        $myTickets = Ticket::where('assigned_to', $userId)
            ->whereIn('status_id', [2, 3]) // 2: Assigned, 3: In Progress
            ->count();

        if ($myTickets === 0) {
            $myTickets = Ticket::whereNotNull('assigned_to')
                ->whereIn('status_id', [2, 3])
                ->count();
        }

        // 2. Belum Didaulat (Unassigned)
        $unassignedTickets = Ticket::whereNull('assigned_to')
            ->where('status_id', 1) // 1: Open
            ->count();

        // 3. Selesai Hari Ini
        $completedToday = Ticket::whereIn('status_id', [4, 5]) // 4: Resolved, 5: Closed
            ->whereDate('updated_at', Carbon::today())
            ->count();

        // 4. Perhitungan Persentase Kepatuhan SLA (%) untuk Audit
        $totalSlaCount = DB::table('ticket_slas')->count();
        $slaOnTimeCount = DB::table('ticket_slas')
            ->where('response_breached', false)
            ->where('resolution_breached', false)
            ->count();
        $slaComplianceRate = $totalSlaCount > 0 
            ? round(($slaOnTimeCount / $totalSlaCount) * 100, 1) 
            : 100;

// 5. Tren Bulanan (Masuk vs Selesai - 6 Bulan Terakhir - PostgreSQL Compatible)
        $monthlyTrends = Ticket::select(
            DB::raw("TO_CHAR(created_at, 'Mon YYYY') as month"),
            DB::raw("COUNT(*) as incoming"),
            DB::raw("SUM(CASE WHEN status_id IN (4, 5) THEN 1 ELSE 0 END) as resolved")
        )
        ->groupBy(DB::raw("TO_CHAR(created_at, 'Mon YYYY')"))
        ->orderBy(DB::raw("MIN(created_at)"), 'asc')
        ->limit(6)
        ->get();

        // 6. Top 5 Kategori Paling Bertenaga
        $topCategories = TicketCategory::withCount('tickets')
            ->orderBy('tickets_count', 'desc')
            ->limit(5)
            ->get()
            ->map(fn($cat) => [
                'name' => $cat->name,
                'count' => $cat->tickets_count,
            ]);

        // 7. Beban Kerja Staf ICT (Workload)
        $agentWorkloads = User::whereHas('assignedTickets')
            ->withCount(['assignedTickets' => function ($q) {
                $q->whereIn('status_id', [2, 3]); // Hanya hitung tiket aktif
            }])
            ->get()
            ->map(fn($agent) => [
                'name' => $agent->name,
                'active_tickets' => $agent->assigned_tickets_count,
            ]);

        return response()->json([
            // Key Asli Anda
            'my_tickets'          => $myTickets,
            'unassigned_tickets'  => $unassignedTickets,
            'completed_today'     => $completedToday,
            'open_tickets'        => Ticket::where('status_id', 1)->count(),
            'assigned_tickets'    => Ticket::where('status_id', 2)->count(),
            'in_progress_tickets' => Ticket::where('status_id', 3)->count(),
            'resolved_tickets'    => Ticket::where('status_id', 4)->count(),
            'closed_tickets'      => Ticket::where('status_id', 5)->count(),

            // SLA Details
            'sla_on_time'             => $slaOnTimeCount,
            'sla_response_breached'   => DB::table('ticket_slas')->where('response_breached', true)->count(),
            'sla_resolution_breached' => DB::table('ticket_slas')->where('resolution_breached', true)->count(),
            'sla_compliance_rate'     => $slaComplianceRate,

            // Tambahan untuk Grafik Frontend (Analytics)
            'monthly_trends'  => $monthlyTrends,
            'top_categories'  => $topCategories,
            'agent_workloads' => $agentWorkloads,
        ]);
    }
}