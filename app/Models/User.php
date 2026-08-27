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

    // Relasi ke Role
    public function role()
    {
        return $this->belongsTo(Role::class, 'role_id');
    }

    // Relasi ke Department (WAJIB DITAMBAHKAN)
    public function department()
    {
        return $this->belongsTo(Department::class, 'department_id');
    }

    /**
     * Memberitahu Laravel kolom password yang dipakai.
     */
    public function getAuthPassword()
    {
        return $this->password_hash;
    }

    // Tambahkan fungsi ini di dalam class User (App\Models\User)

public function assignedTickets()
{
    return $this->hasMany(Ticket::class, 'assigned_to'); // Sesuaikan 'assigned_to' jika kolom foreign key di database Anda berbeda nama
}
}