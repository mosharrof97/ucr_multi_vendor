<?php

namespace Database\Seeders;

use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;
use App\Models\District;
use Illuminate\Support\Facades\File;

class DistrictSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        $json = File::get(path:'database/json/districts.json');
        $designations = collect(json_decode($json));
        $designations->each(function($designation){
            District::create([
                'name'=>$designation->name,
            ]);
        });
    }
}
