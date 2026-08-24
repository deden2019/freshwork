<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Ticket extends Model
{
    protected $table = 'tickets';

    protected $fillable = [
        'ticket_number',
        'requester_id',
        'assigned_to',
        'group_id',
        'category_id',
        'priority_id',
        'status_id',
        'subject',
        'description',
        'opened_at',
        'assigned_at',
        'resolved_at',
        'closed_at'
    ];

    /* ================= RELASI BELONGS TO ================= */

    public function requester()
    {
        return $this->belongsTo(User::class, 'requester_id');
    }

    public function assignee()
    {
        return $this->belongsTo(User::class, 'assigned_to');
    }

    public function status()
    {
        return $this->belongsTo(TicketStatus::class, 'status_id');
    }

    // Opsi Tambahan: Relasi Group, Category, Priority (jika modelnya ada)
    public function group()
    {
        return $this->belongsTo(Group::class, 'group_id');
    }

    public function category()
    {
        return $this->belongsTo(Category::class, 'category_id');
    }

    public function priority()
    {
        return $this->belongsTo(Priority::class, 'priority_id');
    }

    /* ================= RELASI HAS MANY ================= */

    public function comments()
    {
        return $this->hasMany(TicketComment::class, 'ticket_id');
    }

    public function attachments()
    {
        return $this->hasMany(TicketAttachment::class, 'ticket_id');
    }

    public function worklogs()
    {
        return $this->hasMany(TicketWorklog::class, 'ticket_id');
    }

    public function customFieldValues()
    {
        return $this->hasMany(TicketFieldValue::class, 'ticket_id')->with('field');
    }
    public function statusHistories()
    {
        return $this->hasMany(TicketStatusHistory::class, 'ticket_id');
    }

    public function assignmentHistories()
    {
        return $this->hasMany(TicketAssignmentHistory::class, 'ticket_id');
    }
}