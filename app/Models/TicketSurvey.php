<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class TicketSurvey extends Model
{
    protected $table = 'ticket_surveys';

    public $timestamps = false;

    protected $fillable = [
        'ticket_id',
        'rating',
        'comment',
        'created_at'
    ];

    public function ticket()
    {
        return $this->belongsTo(Ticket::class);
    }
}