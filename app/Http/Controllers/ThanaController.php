<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\District;
use App\Models\Thana;

class ThanaController extends Controller
{
    public function thana(Request $request)
    {
        $district = District::where('name', $request->district)->first();

        if (!$district) {
            return response()->json([
                'status' => false,
                'message' => 'District not found',
            ], 404);
        }

        $thana = Thana::where('district_id', $district->id)
              ->select('name') 
              ->distinct()
              ->orderBy('name', 'asc')
              ->get();


        return response()->json([
            'status' => true,
            'thana' => $thana,
        ]);
    }
}
