<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Department extends Model
{
    use HasFactory;

    // Matikan timestamps otomatis bawaan Laravel
    public $timestamps = false;

    protected $fillable = [
        'name',
        'description',
    ];
}