<?php

namespace Database\Seeders;

use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;
use App\Models\Admin;
use App\Models\AdminUser;
use App\Models\Company;
use App\Models\User;
use Illuminate\Support\Facades\Hash;

class AdminCompanySeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        $admin = Admin::create([
            'name' => 'UCR',
            'phone' => '01478451250',
            'email' => 'admin@gmail.com',
            'address' => 'New Eskaton',
            'thana' => 'Ramna',
            'district' => 'Dhaka',
            'logo' => 'Logo_125425.jpg',
            'info' => 'Company',
        ]);

        AdminUser::create([
            'admin_id' => $admin->id,            
            'name' => 'UCR',
            'role_id' => 1,
            'role_name'=>'super_admin',
            'phone' => '0124578451',
            'email' => 'test@example.com',
            'password' => Hash::make('test@example.com'),
        ]);

        $company = Company::create([
            'name' => 'UCR',
            'username'=>'ucr',
            'phone' => '01478451250',
            'email' => 'admin@gmail.com',
            'address' => 'New Eskaton',
            'thana' => 'Ramna',
            'district' => 'Dhaka',
            'logo' => 'Logo_125425.jpg',
            'info' => 'Company',
        ]);

        User::create([
            'company_id' => $company->id,
            'role_id' => 1,
            'role_name'=>'super_admin',
            'name' => 'super admin',
            'phone' => '0124578451',
            'email' => 'test@example.com',
            'password' => Hash::make('test@example.com'),
            'address' => 'test@example.com',
            'district' => 'Dhaka',
        ]);
    }
}
