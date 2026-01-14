<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\User;
use Illuminate\Support\Facades\Hash;

class StudentAccountSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        User::create([
            'name' => 'L&S Student',
            'email' => 'student@example.com',
            'status' => 'student',
            'password' => Hash::make('password321'),
            'role' => 'student',
        ]);
    }
}
