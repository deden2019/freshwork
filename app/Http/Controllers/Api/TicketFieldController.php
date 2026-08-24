<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\CategoryField; // Atau sesuaikan dengan nama Model field Anda (misal: TicketField)
use Illuminate\Http\Request;

class TicketFieldController extends Controller
{
    // Mengambil daftar field berdasarkan category_id
    public function index(Request $request)
    {
        $query = CategoryField::query();

        if ($request->has('category_id')) {
            $query->where('category_id', $request->category_id);
        }

        $fields = $query->orderBy('order_index', 'asc')->get();

        return response()->json($fields);
    }

    // Menyimpan field baru
    public function store(Request $request)
    {
        $validated = $request->validate([
            'category_id' => 'required|integer',
            'field_label' => 'required|string',
            'field_name'  => 'required|string',
            'field_type'  => 'required|string',
            'options'     => 'nullable|array',
            'is_required' => 'boolean',
            'order_index' => 'nullable|integer',
        ]);

        $field = CategoryField::create($validated);

        return response()->json($field, 201);
    }
}