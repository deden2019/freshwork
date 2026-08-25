<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\SybaseUser; // Menggunakan model khusus Sybase
use Illuminate\Http\Request;
use Illuminate\Validation\Rule;

class SybaseUserController extends Controller
{
    // 1. Get All Users dari Sybase
    public function index(Request $request)
    {
        $users = SybaseUser::with(['department', 'role'])
            ->when($request->search, function ($query, $search) {
                $query->where('Nama', 'like', "%{$search}%")
                      ->orWhere('Id', 'like', "%{$search}%");
            })
            ->when($request->role_id, function ($query, $roleId) {
                $query->where('Level', $roleId);
            })
            ->orderBy('Id', 'desc')
            ->get();

        return response()->json($users);
    }

    // 2. Tambah User Sybase Baru
    public function store(Request $request)
    {
        $validated = $request->validate([
            'employee_number' => 'required|string|unique:sybase.dba.user_list,Id',
            'full_name'       => 'required|string|max:255',
            'password'        => 'required|string|min:6',
            'role_id'         => 'required|integer',
            'department_id'   => 'nullable',
        ]);

        $user = SybaseUser::create([
            'Id'        => $validated['employee_number'],
            'Nama'      => $validated['full_name'],
            'Password'  => $validated['password'], // Disimpan teks biasa sesuai format PowerBuilder
            'Level'     => $validated['role_id'],
            'Poli Id'   => $validated['department_id'] ?? null,
        ]);

        return response()->json(['message' => 'User Sybase berhasil ditambahkan', 'data' => $user], 201);
    }

    // 3. Update User Sybase
    public function update(Request $request, $id)
    {
        $user = SybaseUser::findOrFail($id);

        $validated = $request->validate([
            'employee_number' => ['required', 'string', Rule::unique('sybase.dba.user_list', 'Id')->ignore($user->Id, 'Id')],
            'full_name'       => 'required|string|max:255',
            'password'        => 'nullable|string|min:6',
            'role_id'         => 'required|integer',
            'department_id'   => 'nullable',
        ]);

        $data = [
            'Id'      => $validated['employee_number'],
            'Nama'    => $validated['full_name'],
            'Level'   => $validated['role_id'],
            'Poli Id' => $validated['department_id'] ?? null,
        ];

        if (!empty($validated['password'])) {
            $data['Password'] = $validated['password'];
        }

        $user->update($data);

        return response()->json(['message' => 'User Sybase berhasil diperbarui', 'data' => $user]);
    }

    // 4. Hapus User Sybase
    public function destroy($id)
    {
        $user = SybaseUser::findOrFail($id);
        $user->delete();

        return response()->json(['message' => 'User Sybase berhasil dihapus']);
    }
}