<?php

namespace App\Http\Controllers\Api;

use App\Models\User;

class UserController
{
    public function index()
    {
        return User::select(
            'id',
            'employee_number',
            'full_name',
            'email',
            'phone',
            'role_id',
            'department_id',
            'is_active'
        )->get();
    }
}