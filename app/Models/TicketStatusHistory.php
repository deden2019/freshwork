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

    public function changedBy()
    {
        return $this->belongsTo(User::class, 'changed_by');
    }

    // Tambahkan relasi ini untuk mengambil nama status lama
    public function oldStatus()
    {
        return $this->belongsTo(TicketStatus::class, 'old_status_id'); // Sesuaikan nama model Status Anda jika berbeda (misal: Status::class)
    }

    // Tambahkan relasi ini untuk mengambil nama status baru
    public function newStatus()
    {
        return $this->belongsTo(TicketStatus::class, 'new_status_id');
    }
}