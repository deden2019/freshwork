<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class TicketFieldValue extends Model
{
    use HasFactory;

    protected $fillable = [
        'ticket_id',
        'category_field_id',
        'field_value',
    ];

    // Relasi ke Ticket
    public function ticket()
    {
        return $this->belongsTo(Ticket::class, 'ticket_id');
    }

    // Relasi ke Master Field
    public function field()
    {
        return $this->belongsTo(CategoryField::class, 'category_field_id');
    }
}