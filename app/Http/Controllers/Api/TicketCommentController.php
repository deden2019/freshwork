<?php

namespace App\Http\Controllers\Api;

use App\Models\TicketComment;
use Illuminate\Http\Request;

class TicketCommentController
{
    public function index($ticketId)
    {
        return TicketComment::with('user')
            ->where('ticket_id', $ticketId)
            ->get();
    }

public function store(Request $request, $ticketId)
{
    $request->validate([
        'comment' => 'required'
    ]);

    return TicketComment::create([
        'ticket_id' => $ticketId,
        'user_id' => auth()->id(),
        'comment' => $request->comment,
        'created_at' => now()
    ]);
}

}
