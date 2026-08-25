<?php

namespace App\Models;

use Illuminate\Foundation\Auth\User as Authenticatable;
use Illuminate\Notifications\Notifiable;
use Laravel\Sanctum\HasApiTokens;

class SybaseUser extends Authenticatable
{
    use HasApiTokens, Notifiable;

    // Arahkan ke koneksi Sybase yang sudah kita buat di database.php
    protected $connection = 'sybase';

    // Arahkan ke tabel Sybase kantor
    protected $table = 'dba.user_list';

    // Primary key Sybase berbentuk string/varchar (misal: "ALEXL")
    protected $primaryKey = 'Id';
    public $incrementing = false; 
    protected $keyType = 'string';

    // Nonaktifkan timestamps karena di tabel Sybase tidak ada kolom created_at/updated_at
    public $timestamps = false;

    protected $fillable = [
        'Id',
        'Nama',
        'Password',
        'Level',
        'Poli Id',
    ];

    protected $hidden = [
        'Password'
    ];

    // ==========================================
    // ACCESSOR & MUTATOR 
    // Agar Controller lama Anda TETAP BISA MEMBACA 
    // nama properti seperti full_name, employee_number, dll.
    // ==========================================
    
    public function getEmployeeNumberAttribute() { return $this->attributes['Id'] ?? null; }
    public function setEmployeeNumberAttribute($value) { $this->attributes['Id'] = $value; }

    public function getFullNameAttribute() { return $this->attributes['Nama'] ?? null; }
    public function setFullNameAttribute($value) { $this->attributes['Nama'] = $value; }

    public function getPasswordHashAttribute() { return $this->attributes['Password'] ?? null; }
    public function setPasswordHashAttribute($value) { $this->attributes['Password'] = $value; }

    public function getRoleIdAttribute() { return $this->attributes['Level'] ?? null; }
    public function setRoleIdAttribute($value) { $this->attributes['Level'] = $value; }

    public function getDepartmentIdAttribute() { return $this->attributes['Poli Id'] ?? null; }
    public function setDepartmentIdAttribute($value) { $this->attributes['Poli Id'] = $value; }

    // Menyesuaikan fungsi auth password bawaan Laravel
    public function getAuthPassword()
    {
        return $this->Password;
    }

    // Relasi opsional jika diperlukan
    public function role()
    {
        return $this->belongsTo(Role::class, 'Level', 'id');
    }

    public function department()
    {
        return $this->belongsTo(Department::class, 'Poli Id', 'id');
    }
}