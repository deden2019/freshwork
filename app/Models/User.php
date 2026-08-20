<?php

namespace App\Models;

use Illuminate\Foundation\Auth\User as Authenticatable;
use Illuminate\Notifications\Notifiable;
use Laravel\Sanctum\HasApiTokens;

class User extends Authenticatable
{
    use HasApiTokens, Notifiable;

    protected $table = 'users';

    protected $fillable = [
        'full_name',
        'email',
        'password_hash',
        'role_id',
        'department_id',
        'phone',
        'employee_number',
        'is_active'
    ];

    protected $hidden = [
        'password_hash'
    ];

    public function role()
    {
        return $this->belongsTo(Role::class);
    }

    /**
     * Memberitahu Laravel kolom password yang dipakai.
     */
    public function getAuthPassword()
    {
        return $this->password_hash;
    }
}