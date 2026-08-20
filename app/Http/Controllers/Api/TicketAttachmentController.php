<?php

namespace App\Http\Controllers\Api;

use App\Models\TicketAttachment;
use Illuminate\Http\Request;

class TicketAttachmentController
{
    public function index($ticketId)
    {
        return TicketAttachment::where(
            'ticket_id',
            $ticketId
        )->get();
    }

public function store(Request $request, $ticketId)
{
    $request->validate([
        'file_name' => 'required',
        'file_path' => 'required'
    ]);

    return TicketAttachment::create([
        'ticket_id' => $ticketId,
        'file_name' => $request->file_name,
        'file_path' => $request->file_path,
        'uploaded_by' => auth()->id(),
        'created_at' => now()
    ]);
}
}