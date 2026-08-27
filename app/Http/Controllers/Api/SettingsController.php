<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Settings;
use Illuminate\Support\Facades\Storage;

class SettingsController extends Controller
{
    // Ambil data setting (bisa diakses publik untuk halaman login, atau dilindungi auth untuk admin)
    public function index()
    {
        $settings = Settings::first() ?? Settings::create([
            'company_name' => 'Freshwork Helpdesk',
            'email' => '',
            'phone' => '',
            'address' => ''
        ]);
        return response()->json($settings);
    }

    // Update setting & upload logo
    public function update(Request $request)
    {
        $settings = Settings::first() ?? new Settings();

        $request->validate([
            'company_name' => 'required|string|max:255',
            'company_logo' => 'nullable|image|mimes:jpeg,png,jpg,svg|max:2048',
            'login_logo' => 'nullable|image|mimes:jpeg,png,jpg,svg|max:2048',
        ]);

        $settings->company_name = $request->company_name;

        // Upload Logo Utama
        if ($request->hasFile('company_logo')) {
            if ($settings->company_logo) {
                Storage::disk('public')->delete($settings->company_logo);
            }
            $settings->company_logo = $request->file('company_logo')->store('logos', 'public');
        }

        // Upload Logo Login
      if ($request->hasFile('logo')) {
    // Simpan file ke storage/public/logos (misalnya)
    $path = $request->file('logo')->store('logos', 'public');

    // Simpan path ke database
    $setting->logo = $path;
}

        $settings->save();

        return response()->json([
            'message' => 'Pengaturan perusahaan berhasil diperbarui!',
            'data' => $settings
        ]);
    }
}