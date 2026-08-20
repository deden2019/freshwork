<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class TicketStatusHistory extends Model
{
    protected $table = 'ticket_status_histories';

    public $timestamps = false;

    protected $fillable = [
        'ticket_id',
        'old_status_id',
        'new_status_id',
        'changed_by',
        'changed_at'
    ];
}
