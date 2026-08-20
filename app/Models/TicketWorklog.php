<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class TicketWorklog extends Model
{
    protected $table = 'ticket_worklogs';

    public $timestamps = false;

    protected $fillable = [
        'ticket_id',
        'engineer_id',
        'work_minutes',
        'work_description',
        'created_at'
    ];

    public function engineer()
    {
        return $this->belongsTo(
            User::class,
            'engineer_id'
        );
    }
}
