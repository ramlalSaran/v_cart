<?php

namespace Database\Seeders;

use App\Models\User;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\Hash;
use Illuminate\Database\Console\Seeds\WithoutModelEvents;

class AdminUserSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        User::updateOrCreate(
            ['email' => 'admin@vcart.com'], // unique check
            [
                'name' => 'Super Admin',
                'phone' => '9999999999',
                'profile_image' => 'default.png',
                'is_admin' => 1,
                'password' => Hash::make('admin123'), // password encrypted
            ]
        );
    }
}
