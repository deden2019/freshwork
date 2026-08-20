<?php

namespace App\Http\Controllers\Api;

use App\Models\Permission;

class PermissionController
{
    public function index()
    {
        return Permission::all();
    }
}