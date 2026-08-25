<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class CategoryField extends Model
{
    use HasFactory;

    protected $fillable = [
        'category_id',
        'field_label',
        'field_name',
        'field_type',
        'options',
        'is_required',
        'placeholder',
        'order_index',
    ];

    protected $casts = [
        'options' => 'array',
        'is_required' => 'boolean',
    ];

    // Relasi balik ke Category
    public function category()
    {
        return $this->belongsTo(TicketCategory::class, 'category_id');
    }

    // Relasi ke nilai jawaban tiket
    public function values()
    {
        return $this->hasMany(TicketFieldValue::class, 'category_field_id');
    }
}