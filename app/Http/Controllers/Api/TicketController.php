<?php

namespace App\Http\Controllers\Api;

use App\Models\Ticket;
use App\Models\TicketAttachment; // <--- Menggunakan Model TicketAttachment milik kamu
use Illuminate\Http\Request;
use App\Models\TicketAssignmentHistory;
use App\Models\TicketStatusHistory;
use Illuminate\Support\Facades\DB;

class TicketController
{
    public function index(Request $request)
    {
        $user = $request->user();

        // Load relasi role dari model User
        if (!$user->relationLoaded('role')) {
            $user->load('role'); 
        }
        
        $roleName = strtoupper($user->role->name ?? '');

        $query = Ticket::with(['requester', 'assignee', 'status', 'attachments.user']);

        // LOGIKA FILTER:
        // Jika BUKAN Admin/Agent/Supervisor, filter hanya tiket buatan user tersebut
        if (!in_array($roleName, ['SUPER_ADMIN', 'ADMIN', 'AGENT', 'SUPERVISOR'])) {
            $query->where('requester_id', $user->id); // ✅ Menggunakan requester_id
        }

        // Filter Search
        if ($request->filled('search')) {
            $search = $request->search;
            $query->where(function($q) use ($search) {
                $q->where('ticket_number', 'like', "%{$search}%")
                  ->orWhere('subject', 'like', "%{$search}%");
            });
        }

        // Filter Status
        if ($request->filled('status')) {
            $query->where('status_id', $request->status);
        }

        // Filter Priority
        if ($request->filled('priority')) {
            $query->where('priority', $request->priority);
        }

        $tickets = $query->latest()->get();

        return response()->json([
            'status' => 'success',
            'data'   => $tickets
        ]);
    }

    public function storeComment(Request $request, $ticketId)
    {
        $request->validate(['comment' => 'required']);
        $user = $request->user();
        $user->load('role');
        $roleName = strtoupper($user->role->name ?? '');

        $ticket = Ticket::findOrFail($ticketId);

        // Otomasi khusus untuk Tim IT (SUPER_ADMIN, ADMIN, AGENT, SUPERVISOR)
        if (in_array($roleName, ['SUPER_ADMIN', 'ADMIN', 'AGENT', 'SUPERVISOR'])) {
            // 1. Jika tiket belum ada assignee, otomatis tugaskan ke Agent yang membalas ini
            if (!$ticket->assigned_to) {
                $ticket->assigned_to = $user->id;
                $ticket->assigned_at = now();
            }

            // 2. Jika status masih Open (1), otomatis ubah ke In Progress (2) saat agent membalas
            if ($ticket->status_id == 1) {
                $ticket->status_id = 2; // ID Status In Progress
            }

            $ticket->save();
        }

        // Simpan Komentar
        $comment = $ticket->comments()->create([
            'user_id' => $user->id,
            'comment' => $request->comment,
            'is_internal' => $request->is_internal ?? false,
        ]);

        return response()->json($comment->load('user'), 201);
    }

    public function store(Request $request)
    {
        // 1. Validasi Input dan File Attachments
        $request->validate([
            'subject'       => 'required',
            'description'   => 'required',
            'attachments.*' => 'nullable|file|mimes:jpg,jpeg,png,pdf,doc,docx,xls,xlsx,zip,rar|max:5120',
        ]);

        // 2. Buat Tiket Baru
        $ticket = Ticket::create([
            'ticket_number' => 'TKT-' . time(),
            'requester_id'  => auth()->id(),
            'subject'        => $request->subject,
            'description'    => $request->description,
            'status_id'      => 1,
            'opened_at'      => now(),
        ]);

        // 3. Simpan Lampiran jika file diunggah
        if ($request->hasFile('attachments')) {
            foreach ($request->file('attachments') as $file) {
                // Simpan file ke folder storage/app/public/attachments
                $filePath = $file->store('attachments', 'public');

                // Simpan record ke tabel ticket_attachments
                TicketAttachment::create([
                    'ticket_id'   => $ticket->id,
                    'file_name'   => $file->getClientOriginalName(),
                    'file_path'   => $filePath,
                    'uploaded_by' => auth()->id(),
                    'created_at'  => now(),
                ]);
            }
        }

        DB::table('ticket_slas')->insert([
            'ticket_id'           => $ticket->id,
            'sla_id'              => 1,
            'response_due'        => now()->addHours(4),
            'resolution_due'      => now()->addDay(),
            'response_breached'   => false,
            'resolution_breached' => false,
        ]);

        // Load relasi agar data lengkap dikembalikan ke frontend
        return response()->json($ticket->load(['requester', 'assignee', 'status', 'attachments.user']), 201);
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
        
        if ($request->has('status_id')) {
            $ticket->status_id = $request->status_id;
        }
        if ($request->has('status')) {
            $ticket->status = $request->status;
        }

        $ticket->save();

        return response()->json(['message' => 'Ticket updated successfully', 'data' => $ticket]);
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