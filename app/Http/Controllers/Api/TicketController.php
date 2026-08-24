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

    // LOGIKA FILTER ROLE:
    if ($roleName === 'AGENT') {
        // 1. Agent hanya melihat tiket yang sesuai dengan Support Group tempat dia terdaftar
        $userGroupIds = \DB::table('support_group_members')
            ->where('user_id', $user->id)
            ->pluck('group_id');

        $query->whereIn('group_id', $userGroupIds);

    } elseif (!in_array($roleName, ['SUPER_ADMIN', 'ADMIN', 'SUPERVISOR'])) {
        // 2. Jika User Biasa, hanya lihat tiket buatan sendiri
        $query->where('requester_id', $user->id);
    }
    // (Jika SUPER_ADMIN, ADMIN, atau SUPERVISOR, akan melewati filter di atas sehingga bisa melihat SEMUA tiket)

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
        $query->where('priority_id', $request->priority); // Disesuaikan ke priority_id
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
        'priority_id'   => 'nullable|integer',
        'department_id' => 'nullable|integer',
        'category_id'   => 'nullable|integer',
        'attachments.*' => 'nullable|file|mimes:jpg,jpeg,png,pdf,doc,docx,xls,xlsx,zip,rar|max:5120',
    ]);

    $priorityId = $request->priority_id ?? 1;

    // 2. Logika Otomatis Menentukan group_id dari Kategori / Parent Kategori
    $groupId = null;
    if ($request->category_id) {
        $category = DB::table('ticket_categories')->where('id', $request->category_id)->first();
        
        if ($category) {
            // Cek group_id langsung dari kategori
            $groupId = $category->support_group_id;

            // Jika NULL, cek group_id milik Kategori Utama (Parent)
            if (!$groupId && $category->parent_id) {
                $parentCategory = DB::table('ticket_categories')->where('id', $category->parent_id)->first();
                $groupId = $parentCategory ? $parentCategory->support_group_id : null;
            }
        }
    }

    // 3. Buat Tiket Baru
    $ticket = Ticket::create([
        'ticket_number' => 'TKT-' . time(),
        'requester_id'  => auth()->id() ?? 1,
        'subject'       => $request->subject,
        'description'   => $request->description,
        'priority_id'   => $priorityId,
        'department_id' => $request->department_id,
        'category_id'   => $request->category_id,
        'group_id'      => $groupId, // Terisi otomatis ID tim (2 = Infrastructure, 4 = Software)
        'status_id'     => $request->status_id ?? 1,
        'opened_at'     => now(),
    ]);

    // 4. Simpan Lampiran jika file diunggah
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

    // 5. Ambil durasi SLA otomatis dari database berdasarkan priority_id
   // 4. Ambil durasi SLA otomatis dari database
$slaData = $this->getSlaFromDatabase($priorityId);

DB::table('ticket_slas')->insert([
    'ticket_id'           => $ticket->id,
    'sla_id'              => $slaData['sla_id'],
    'response_due'        => now()->addMinutes($slaData['response_minutes']),
    'resolution_due'      => now()->addMinutes($slaData['resolution_minutes']),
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
            'worklogs.engineer',
            'statusHistories.changedBy', 
            'statusHistories.oldStatus',   // <--- Tambahkan ini
            'statusHistories.newStatus',   // <--- Tambahkan ini
            'assignmentHistories.assignedBy'
        ])->findOrFail($id);
    }

    public function update(Request $request, $id)
    {
        $ticket = Ticket::findOrFail($id);
        
        $currentUserId = auth()->id() ?? 1;

        // 1. Cek perubahan Status
        if ($request->has('status_id') && $ticket->status_id != $request->status_id) {
            TicketStatusHistory::create([
                'ticket_id'     => $ticket->id,
                'old_status_id' => $ticket->status_id,    // <--- Diubah dari 'old_status'
                'new_status_id' => $request->status_id,   // <--- Diubah dari 'new_status'
                'changed_by'    => $currentUserId,
                'changed_at'    => now(),
            ]);
            $ticket->status_id = $request->status_id;
        }
        
        if ($request->has('status') && $ticket->status != $request->status) {
            $ticket->status = $request->status;
        }

        // 2. Cek perubahan Assignee (Teknisi)
        if ($request->exists('assigned_to') || $request->exists('assignee_id')) {
            $assignedValue = $request->input('assigned_to', $request->input('assignee_id'));
            $newAssignee = $assignedValue ?: null;

            if ($ticket->assigned_to != $newAssignee) {
                TicketAssignmentHistory::create([
                    'ticket_id' => $ticket->id,
                    'old_assignee' => $ticket->assigned_to,
                    'new_assignee' => $newAssignee,
                    'assigned_by' => $currentUserId,
                    'assigned_at' => now(),
                ]);
                $ticket->assigned_to = $newAssignee;
                $ticket->assigned_at = now();
            }
        }

        // === BAGIAN PRIORITAS ===
        if ($request->has('priority_id') || $request->has('priority')) {
            $inputPriority = $request->priority_id ?? $request->priority;

            if (!is_numeric($inputPriority)) {
                $foundSla = DB::table('slas')->where('name', $inputPriority)->first();
                $priorityId = $foundSla ? $foundSla->id : 1;
            } else {
                $priorityId = $inputPriority;
            }

            $ticket->priority_id = $priorityId;

            $slaData = $this->getSlaFromDatabase($priorityId);
            $createdAt = Carbon::parse($ticket->created_at);

            DB::table('ticket_slas')->updateOrInsert(
                ['ticket_id' => $ticket->id],
                [
                    'sla_id'              => $slaData['sla_id'],
                    'response_due'        => $createdAt->copy()->addMinutes($slaData['response_minutes']),
                    'resolution_due'      => $createdAt->copy()->addMinutes($slaData['resolution_minutes']),
                    'updated_at'          => now(),
                ]
            );
        }

        $ticket->save();

return response()->json([
            'message' => 'Ticket updated successfully', 
            'data' => $ticket->load([
                'assignee', 
                'status', 
                'statusHistories.changedBy',     // <--- Tambahkan ini agar langsung terkirim
                'assignmentHistories.assignedBy' // <--- Tambahkan ini agar langsung terkirim
            ])
        ]);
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
    $query = DB::table('slas');
    
    if (is_numeric($priorityId)) {
        $query->where('id', $priorityId);
    } else {
        // Hanya mencari ke kolom 'name' (karena kolom 'priority' tidak ada di tabel slas)
        $query->where('name', $priorityId);
    }

    $sla = $query->first();

    // Jika tidak ketemu, ambil data pertama di tabel slas sebagai fallback
    if (!$sla) {
        $sla = DB::table('slas')->first();
    }

    return [
        'sla_id'             => $sla->id ?? 1,
        'response_minutes'   => $sla->response_time_minutes ?? 60,   
        'resolution_minutes' => $sla->resolution_time_minutes ?? 1440, 
    ];
}
}