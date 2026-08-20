<?php

namespace App\Http\Controllers\Api;

use App\Models\Ticket;
use Illuminate\Http\Request;
use App\Models\TicketAssignmentHistory;
use App\Models\TicketStatusHistory;
use Illuminate\Support\Facades\DB;

class TicketController
{
    public function index()
    {
        return Ticket::with([
            'requester',
            'assignee'
        ])->get();
    }

    public function store(Request $request)
    {
        $request->validate([
            'subject' => 'required',
            'description' => 'required'
        ]);

        $ticket = Ticket::create([
            'ticket_number' => 'TKT-' . time(),
            'requester_id' => auth()->id(),
            'subject' => $request->subject,
            'description' => $request->description,
            'status_id' => 1,
            'opened_at' => now(),
        ]);

        DB::table('ticket_slas')->insert([
    'ticket_id' => $ticket->id,
    'sla_id' => 1,
    'response_due' => now()->addHours(4),
    'resolution_due' => now()->addDay(),
    'response_breached' => false,
    'resolution_breached' => false,
]);


        return response()->json($ticket, 201);
    }

public function show($id)
{
    return Ticket::with([
    'requester',
    'assignee',
    'status',
    'comments.user',
    'attachments.user',
    'worklogs.engineer'
])->findOrFail($id);
}



public function update(Request $request, $id)
{
    $ticket = Ticket::findOrFail($id);

    $oldStatus = $ticket->status_id;

    $ticket->update($request->all());

    if ($request->has('status_id')) {

        TicketStatusHistory::create([
            'ticket_id'     => $ticket->id,
            'old_status_id' => $oldStatus,
            'new_status_id' => $request->status_id,
            'changed_by'    => auth()->id(),
            'changed_at'    => now(),
        ]);

    }

    return response()->json($ticket);
}

public function assign(Request $request, $id)
{
    $ticket = Ticket::findOrFail($id);

    TicketAssignmentHistory::create([
        'ticket_id' => $ticket->id,
        'old_assignee' => $ticket->assigned_to,
        'new_assignee' => $request->assigned_to,
        'assigned_by' => auth()->id(),
        'assigned_at' => now(),
    ]);

    $ticket->assigned_to = $request->assigned_to;
    $ticket->assigned_at = now();

    $ticket->save();

    return response()->json($ticket);
}


}