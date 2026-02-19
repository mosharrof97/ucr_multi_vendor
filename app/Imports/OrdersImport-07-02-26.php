<?php

namespace App\Imports;

use App\Models\Order;
use App\Models\Event;
use Illuminate\Support\Arr;
use Illuminate\Support\Str;
use Maatwebsite\Excel\Concerns\ToModel;
use Maatwebsite\Excel\Concerns\WithHeadingRow;
use PhpOffice\PhpSpreadsheet\Shared\Date as ExcelDate;


class OrdersImport implements ToModel, WithHeadingRow
{
    /**
    * @param array $row
    *
    * @return \Illuminate\Database\Eloquent\Model|null
    */
    public function model(array $row)
    {
        
        $formatDate = function ($value) {
            if (empty($value) || strtolower($value) === 'null') {
                return null;
            }
            if (is_numeric($value)) {
                return ExcelDate::excelToDateTimeObject($value)->format('Y-m-d H:i:s');
            }
            return date('Y-m-d H:i:s', strtotime($value));
        };

        do {
            $invoice = 'INV-' . time() . Str::random(8);
        } while (Order::where('invoice', $invoice)->exists());

        $nullIfString = function ($value) {
            return (is_string($value) && strtolower(trim($value)) === 'null') ? null : $value;
        };

        $data = [       
            'event_id'        => $nullIfString($row['event_id']),
            'coupon_id'       => $nullIfString($row['coupon_id']), 
            'invoice'         => $invoice,
            'firstName'       => $nullIfString($row['firstname']),
            'lastName'        => $nullIfString($row['lastname']),
            'gender'          => $nullIfString($row['gender']),
            'date_of_birth'   => $formatDate($row['date_of_birth']),
            'nid'             => $nullIfString($row['nid']),
            'phone' => $row['phone'] !== null ? str_pad((string) $row['phone'], 11, "0", STR_PAD_LEFT) : null,
            'email'           => $nullIfString($row['email']),
            'address'         => $nullIfString($row['address']),
            'tshirt'          => $nullIfString($row['tshirt']),
            'institute'       => $nullIfString($row['institute']),
            'amount'          => $nullIfString($row['amount']),
            'payment_method'  => $nullIfString($row['payment_method']),
            'payment_status'  => '2', 
            'slug'            => generateUniqueSlug(Order::class, $row['firstname']),          
        ];
        // dd($data);
        return new Order($data);
    }
}
