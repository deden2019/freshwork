<?php

namespace App\Http\Controllers\Api;

use App\Models\TicketWorklog;
use Illuminate\Http\Request;

class TicketWorklogController
{
    public function index($ticketId)
    {
        return TicketWorklog::with('engineer')
            ->where('ticket_id', $ticketId)
            ->get();
    }

public function store(Request $request, $ticketId)
{
    $request->validate([
        'work_minutes' => 'required|integer',
        'work_description' => 'required'
    ]);

    return TicketWorklog::create([
        'ticket_id' => $ticketId,
        'engineer_id' => auth()->id(),
        'work_minutes' => $request->work_minutes,
        'work_description' => $request->work_description,
        'created_at' => now()
    ]);
}
}