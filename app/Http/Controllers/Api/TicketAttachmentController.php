<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\TicketAttachment;
use Illuminate\Http\Request;

class TicketAttachmentController extends Controller
{
    public function index($ticketId)
    {
        return TicketAttachment::where('ticket_id', $ticketId)->get();
    }

    public function store(Request $request, $ticketId)
    {
        // 1. Validasi file unggahan (bukan string file_name/file_path)
        $request->validate([
            'file' => 'required|file|mimes:jpg,jpeg,png,pdf,doc,docx,xls,xlsx,zip,rar|max:5120',
        ]);

        // 2. Simpan file ke folder storage/app/public/attachments
        if ($request->hasFile('file')) {
            $uploadedFile = $request->file('file');
            $filePath = $uploadedFile->store('attachments', 'public');

            // 3. Simpan data ke database
            $attachment = TicketAttachment::create([
                'ticket_id'   => $ticketId,
                'file_name'   => $uploadedFile->getClientOriginalName(),
                'file_path'   => $filePath,
                'uploaded_by' => auth()->id() ?? 1,
                'created_at'  => now(),
            ]);

            return response()->json([
                'message' => 'File berhasil diunggah',
                'data'    => $attachment
            ], 201);
        }

        return response()->json(['message' => 'File tidak ditemukan'], 400);
    }
}