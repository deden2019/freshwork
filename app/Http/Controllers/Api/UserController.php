<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;
use Illuminate\Validation\Rule;

class UserController extends Controller
{
    // 1. Get All Users dengan Relasi Role & Department
    public function index(Request $request)
    {
        $users = User::with(['department', 'role'])
            ->when($request->search, function ($query, $search) {
                $query->where('full_name', 'like', "%{$search}%")
                      ->orWhere('email', 'like', "%{$search}%")
                      ->orWhere('employee_number', 'like', "%{$search}%");
            })
            ->when($request->role_id, function ($query, $roleId) {
                $query->where('role_id', $roleId);
            })
            ->orderBy('id', 'desc')
            ->get();

        return response()->json($users);
    }

    // 2. Tambah User / Agent Baru
 // 2. Tambah User / Agent Baru
    public function store(Request $request)
    {
        $validated = $request->validate([
            'employee_number' => 'required|string|unique:users,employee_number',
            'full_name'       => 'required|string|max:255',
            'email'           => 'required|string|email|max:255|unique:users,email',
            'password'        => 'required|string|min:6',
            'phone'           => 'nullable|string',
            'role_id'         => 'required|integer',
            'department_id'   => 'nullable|integer',
            'is_active'       => 'boolean',
        ]);

        $user = User::create([
            'employee_number' => $validated['employee_number'],
            'full_name'       => $validated['full_name'],
            'email'           => $validated['email'],
            'password_hash'   => Hash::make($validated['password']), // Diubah dari password ke password_hash
            'phone'           => $validated['phone'] ?? null,
            'role_id'         => $validated['role_id'],
            'department_id'   => $validated['department_id'] ?? null,
            'is_active'       => $validated['is_active'] ?? true,
        ]);

        return response()->json(['message' => 'User berhasil ditambahkan', 'data' => $user], 201);
    }

    // 3. Update User
    public function update(Request $request, $id)
    {
        $user = User::findOrFail($id);

        $validated = $request->validate([
            'employee_number' => ['required', 'string', Rule::unique('users')->ignore($user->id)],
            'full_name'       => 'required|string|max:255',
            'email'           => ['required', 'email', Rule::unique('users')->ignore($user->id)],
            'password'        => 'nullable|string|min:6',
            'phone'           => 'nullable|string',
            'role_id'         => 'required|integer',
            'department_id'   => 'nullable|integer',
            'is_active'       => 'boolean',
        ]);

        $data = [
            'employee_number' => $validated['employee_number'],
            'full_name'       => $validated['full_name'],
            'email'           => $validated['email'],
            'phone'           => $validated['phone'] ?? null,
            'role_id'         => $validated['role_id'],
            'department_id'   => $validated['department_id'] ?? null,
            'is_active'       => $validated['is_active'] ?? true,
        ];

        if (!empty($validated['password'])) {
            $data['password_hash'] = Hash::make($validated['password']); // Diubah ke password_hash
        }

        $user->update($data);

        return response()->json(['message' => 'User berhasil diperbarui', 'data' => $user]);
    }

    // 4. Hapus User
    public function destroy($id)
    {
        $user = User::findOrFail($id);
        $user->delete();

        return response()->json(['message' => 'User berhasil dihapus']);
    }
}