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
public function user()
{
    return $this->belongsTo(
        User::class,
        'uploaded_by'
    );
}

public function attachments()
{
    return $this->hasMany(TicketAttachment::class, 'ticket_id');
}
}