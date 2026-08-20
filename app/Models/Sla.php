<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Sla extends Model
{
    protected $table = 'slas';

    public $timestamps = false;

    protected $fillable = [
        'name',
        'response_time_minutes',
        'resolution_time_minutes',
        'created_at'
    ];
}