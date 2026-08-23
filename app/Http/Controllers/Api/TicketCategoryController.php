<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\TicketCategory;
use Illuminate\Http\Request;
use App\Models\CategoryField; // Pastikan import model ini di bagian atas


class TicketCategoryController extends Controller
{
    // Fetch semua kategori beserta relasi children & parent
    public function index()
    {
        $categories = TicketCategory::whereNull('parent_id')
            ->with('children')
            ->get();

        return response()->json($categories);
    }

    // Ambil list semua kategori (flat) untuk opsi Parent Dropdown
    public function listAll()
    {
        return response()->json(TicketCategory::all());
    }

    // Tambah Kategori / Sub-Kategori Baru
    public function store(Request $request)
    {
        $request->validate([
            'name' => 'required|string|max:255',
            'description' => 'nullable|string',
            'parent_id' => 'nullable|exists:ticket_categories,id',
        ]);

        $category = TicketCategory::create($request->all());

        return response()->json($category, 201);
    }

    // Edit Kategori / Sub-Kategori
    public function update(Request $request, $id)
    {
        $category = TicketCategory::findOrFail($id);

        $request->validate([
            'name' => 'required|string|max:255',
            'description' => 'nullable|string',
            'parent_id' => 'nullable|exists:ticket_categories,id',
        ]);

        $category->update($request->all());

        return response()->json($category);
    }

    // Hapus Kategori / Sub-Kategori
    public function destroy($id)
    {
        $category = TicketCategory::findOrFail($id);
        
        // Hapus sub-kategori turunannya jika ada
        TicketCategory::where('parent_id', $id)->delete();
        $category->delete();

        return response()->json(['message' => 'Kategori berhasil dihapus']);
    }

  
public function getFields($categoryId)
{
    $fields = CategoryField::where('category_id', $categoryId)
                ->orderBy('order_index', 'asc')
                ->get();

    return response()->json($fields);
}
}