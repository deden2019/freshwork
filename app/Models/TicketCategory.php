<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class TicketCategory extends Model
{
    use HasFactory;

    protected $table = 'ticket_categories';

    protected $fillable = [
        'name',
        'description',
        'parent_id',
    ];

    // Relasi ke Sub-Kategori (Anak)
    public function children()
    {
        return $this->hasMany(TicketCategory::class, 'parent_id');
    }

    // Relasi ke Kategori Induk
    public function parent()
    {
        return $this->belongsTo(TicketCategory::class, 'parent_id');
    }
    public function fields()
    {
        return $this->hasMany(CategoryField::class, 'category_id')->orderBy('order_index', 'asc');
    }
    // TAMBAHKAN INI (Agar withCount('tickets') di controller berjalan lancar)
    public function tickets()
    {
        return $this->hasMany(Ticket::class, 'category_id');
    }
}