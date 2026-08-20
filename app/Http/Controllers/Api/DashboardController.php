<?php

namespace App\Http\Controllers\Api;

use App\Models\User;
use App\Models\Role;
use App\Models\Permission;
use App\Models\Ticket;
use Illuminate\Support\Facades\DB;


class DashboardController
{
public function index()
{
    $openTickets = Ticket::where('status_id', 1)->count();

    $assignedTickets = Ticket::where('status_id', 2)->count();

    $resolvedTickets = Ticket::where('status_id', 4)->count();

    $closedTickets = Ticket::where('status_id', 5)->count();

    $slaResponseBreached = DB::table('ticket_slas')
        ->where('response_breached', true)
        ->count();

    $slaResolutionBreached = DB::table('ticket_slas')
        ->where('resolution_breached', true)
        ->count();

    $slaOnTime = DB::table('ticket_slas')
        ->where('response_breached', false)
        ->where('resolution_breached', false)
        ->count();

    return response()->json([
        'total_users' => User::count(),
        'total_roles' => Role::count(),
        'total_permissions' => Permission::count(),
        'total_tickets' => Ticket::count(),

        'open_tickets' => $openTickets,
        'assigned_tickets' => $assignedTickets,
        'resolved_tickets' => $resolvedTickets,
        'closed_tickets' => $closedTickets,

        'sla_on_time' => $slaOnTime,
        'sla_response_breached' => $slaResponseBreached,
        'sla_resolution_breached' => $slaResolutionBreached,
    ]);
}
}