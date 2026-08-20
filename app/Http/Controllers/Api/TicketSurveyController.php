<?php

namespace App\Http\Controllers\Api;

use App\Models\TicketSurvey;
use Illuminate\Http\Request;

class TicketSurveyController
{
    public function show($ticketId)
    {
        return TicketSurvey::where(
            'ticket_id',
            $ticketId
        )->first();
    }

    public function store(Request $request, $ticketId)
    {
        $request->validate([
            'rating' => 'required|integer|min:1|max:5',
            'comment' => 'nullable|string'
        ]);

        return TicketSurvey::create([
            'ticket_id' => $ticketId,
            'rating' => $request->rating,
            'comment' => $request->comment,
            'created_at' => now()
        ]);
    }
}
