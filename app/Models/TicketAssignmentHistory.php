<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class TicketAssignmentHistory extends Model
{
    protected $table = 'ticket_assignment_histories';

    public $timestamps = false;

    protected $fillable = [
        'ticket_id',
        'old_assignee',
        'new_assignee',
        'assigned_by',
        'assigned_at'
    ];

    // Tambahkan relasi ini
    public function assignedBy()
    {
        return $this->belongsTo(User::class, 'assigned_by');
    }
}