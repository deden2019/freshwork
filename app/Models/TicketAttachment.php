<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class TicketAttachment extends Model
{
    protected $table = 'ticket_attachments';

    public $timestamps = false;

    protected $fillable = [
        'ticket_id',
        'file_name',
        'file_path',
        'uploaded_by',
        'created_at'
    ];

    // Relasi ke User yang mengunggah
    public function user()
    {
        return $this->belongsTo(User::class, 'uploaded_by');
    }

    // Relasi ke Ticket (opsional tapi disarankan)
    public function ticket()
    {
        return $this->belongsTo(Ticket::class, 'ticket_id');
    }
}