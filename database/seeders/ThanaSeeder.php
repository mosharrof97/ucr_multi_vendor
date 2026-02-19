<?php

namespace Database\Seeders;

use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;
use App\Models\District;
use App\Models\Thana;
use Illuminate\Support\Facades\File;

class ThanaSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        $json = File::get(path:'database/json/thana.json');
        $thana = collect(json_decode($json));
        $thana->each(function($data){
            Thana::create([
                'district_id'=>$data->district_id,
                'name'=>$data->name,
                'postoffice'=>$data->postoffice,
                'postcode'=>$data->postcode,
            ]);
        });
    }
}
