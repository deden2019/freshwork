<?php

namespace App\Http\Controllers\Api;

use App\Models\Role;

class RoleController
{
    public function index()
    {
        return Role::all();
    }
}