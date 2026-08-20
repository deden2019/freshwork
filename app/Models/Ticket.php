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
    return $this->belongsTo(
        TicketStatus::class,
        'status_id'
    );
}

public function comments()
{
    return $this->hasMany(
        TicketComment::class,
        'ticket_id'
    );
}

public function attachments()
{
    return $this->hasMany(
        TicketAttachment::class,
        'ticket_id'
    );
}

public function worklogs()
{
    return $this->hasMany(
        TicketWorklog::class,
        'ticket_id'
    );
}


}