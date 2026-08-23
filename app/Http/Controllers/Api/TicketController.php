<?php

namespace App\Http\Controllers\Api;

use App\Models\Ticket;
use App\Models\TicketAttachment; // <--- Menggunakan Model TicketAttachment milik kamu
use Illuminate\Http\Request;
use App\Models\TicketAssignmentHistory;
use App\Models\TicketStatusHistory;
use Illuminate\Support\Facades\DB;
use Carbon\Carbon;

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
        $validated = $request->validate([
            'subject'       => 'required|string',
            'description'   => 'required|string',
            'priority_id'   => 'nullable|integer', // Menerima ID prioritas
            'department_id' => 'nullable|integer',
            'category_id'   => 'nullable|integer',
            'attachments.*' => 'nullable|file|mimes:jpg,jpeg,png,pdf,doc,docx,xls,xlsx,zip,rar|max:5120',
        ]);

        $priorityId = $request->priority_id ?? 1; // Default 1 jika kosong

        // 2. Buat Tiket Baru
        $ticket = Ticket::create([
            'ticket_number' => 'TKT-' . time(),
            'requester_id'  => auth()->id() ?? 1, // fallback jika auth belum terpasang
            'subject'       => $request->subject,
            'description'   => $request->description,
            'priority_id'   => $priorityId,
            'department_id' => $request->department_id,
            'category_id'   => $request->category_id,
            'status_id'     => $request->status_id ?? 1,
            'opened_at'     => now(),
        ]);

        // 3. Simpan Lampiran jika file diunggah
        if ($request->hasFile('attachments')) {
            foreach ($request->file('attachments') as $file) {
                $filePath = $file->store('attachments', 'public');

                TicketAttachment::create([
                    'ticket_id'   => $ticket->id,
                    'file_name'   => $file->getClientOriginalName(),
                    'file_path'   => $filePath,
                    'uploaded_by' => auth()->id() ?? 1,
                    'created_at'  => now(),
                ]);
            }
        }

        // 4. Ambil durasi SLA otomatis dari database berdasarkan priority_id
        $slaData = $this->getSlaFromDatabase($priorityId);

        DB::table('ticket_slas')->insert([
            'ticket_id'           => $ticket->id,
            'sla_id'              => $slaData['sla_id'],
            'response_due'        => now()->addMinutes($slaData['response_hours'] * 60),
            'resolution_due'      => now()->addMinutes($slaData['resolution_hours'] * 60),
            'response_breached'   => false,
            'resolution_breached' => false,
            'created_at'          => now(),
            'updated_at'          => now(),
        ]);

        return response()->json([
            'message' => 'Ticket berhasil dibuat',
            'data'    => $ticket
        ], 201);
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

        // Perbaikan: Gunakan 'assigned_to' dan $request->exists()
        // agar bisa diset menjadi NULL saat memilih "-- Unassigned --"
        if ($request->exists('assigned_to') || $request->exists('assignee_id')) {
            $assignedValue = $request->input('assigned_to', $request->input('assignee_id'));
            $ticket->assigned_to = $assignedValue ?: null;
        }

        // Jika prioritas diubah, perbarui juga kalkulasi SLA berdasarkan database terbaru
        if ($request->has('priority_id') || $request->has('priority')) {
            $priorityId = $request->priority_id ?? $request->priority;
            $ticket->priority_id = $priorityId;

            $slaData = $this->getSlaFromDatabase($priorityId);
            $createdAt = Carbon::parse($ticket->created_at);

            DB::table('ticket_slas')->updateOrInsert(
                ['ticket_id' => $ticket->id],
                [
                    'sla_id'              => $slaData['sla_id'],
                    'response_due'        => $createdAt->copy()->addMinutes($slaData['response_hours'] * 60),
                    'resolution_due'      => $createdAt->copy()->addMinutes($slaData['resolution_hours'] * 60),
                    'updated_at'          => now(),
                ]
            );
        }

        $ticket->save();

        return response()->json(['message' => 'Ticket updated successfully', 'data' => $ticket->load('assignee')]);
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

    /**
     * Helper privat untuk mengambil pengaturan jam SLA dari tabel database 'slas'
     */
    private function getSlaFromDatabase($priorityId)
    {
        // Mencari data SLA di database berdasarkan priority_id
        $sla = DB::table('slas')->where('priority_id', $priorityId)->first();

        // Jika belum disetting di database, gunakan nilai default aman (8 jam & 48 jam)
        if (!$sla) {
            return [
                'sla_id'           => 1,
                'response_hours'   => 8,
                'resolution_hours' => 48,
            ];
        }

        return [
            'sla_id'           => $sla->id,
            'response_hours'   => $sla->response_time_hours ?? 8,
            'resolution_hours' => $sla->resolution_time_hours ?? 48,
        ];
    }
}