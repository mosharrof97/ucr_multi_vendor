<?php

namespace App\Imports;

use App\Models\Event;
use App\Models\Order;
use Illuminate\Support\Str;
use Illuminate\Database\Eloquent\Model;
use Maatwebsite\Excel\Concerns\ToModel;
use Maatwebsite\Excel\Concerns\WithHeadingRow;
use PhpOffice\PhpSpreadsheet\Shared\Date as ExcelDate;

class OrdersImport implements ToModel, WithHeadingRow
{
    
    protected static array $eventCache = [];

    protected function nullIfString($value)
    {
        return (is_string($value) && strtolower(trim($value)) === 'null')
            ? null
            : $value;
    }

    
    protected function formatDate($value)
    {
        if (empty($value) || strtolower($value) === 'null') {
            return null;
        }

        if (is_numeric($value)) {
            return ExcelDate::excelToDateTimeObject($value)->format('Y-m-d H:i:s');
        }

        $time = strtotime($value);
        return $time ? date('Y-m-d H:i:s', $time) : null;
    }

    
    protected function generateInvoice(): string
    {
        do {
            $invoice = 'INV-' . now()->timestamp . Str::random(8);
        } while (Order::where('invoice', $invoice)->exists());

        return $invoice;
    }

    /**
     * @param array $row
     *
     * @return Model|null
     */
    public function model(array $row)
    {
         $eventUniqueId = $row['event_uniqueid'] ?? null;

        if ($eventUniqueId) {
            if (!isset(self::$eventCache[$eventUniqueId])) {
                // id + company_id cache এ রাখি
                $event = Event::where('uniqueid', $eventUniqueId)
                              ->select('id', 'company_id')
                              ->first();
                self::$eventCache[$eventUniqueId] = $event;
            }
        }

        $event = self::$eventCache[$eventUniqueId] ?? null;

        // ❌ Event না থাকলে skip
        if (!$event) {
            return null;
        }

        // Prepare data array
        $data = [
            'company_id'        => $event->company_id,
            'event_id'        => $event->id,
            'coupon_id'       => $this->nullIfString($row['coupon_id'] ?? null),
            'invoice'         => $this->generateInvoice(),
            'firstName'       => $this->nullIfString($row['firstname'] ?? null),
            'lastName'        => $this->nullIfString($row['lastname'] ?? null),
            'gender'          => $this->nullIfString($row['gender'] ?? null),
            'date_of_birth'   => $this->formatDate($row['date_of_birth'] ?? null),
            'nid'             => $this->nullIfString($row['nid'] ?? null),
            'phone'           => isset($row['phone']) 
                                    ? preg_replace('/\D/', '', (string) $row['phone'])
                                    : null,
            'email'           => $this->nullIfString($row['email'] ?? null),
            'address'         => $this->nullIfString($row['address'] ?? null),
            'tshirt'          => $this->nullIfString($row['tshirt'] ?? null),
            'institute'       => $this->nullIfString($row['institute'] ?? null),
            'amount'          => isset($row['amount']) && is_numeric($row['amount'])
                                    ? (float) $row['amount']
                                    : null,
            'payment_method'  => $this->nullIfString($row['payment_method'] ?? null),
            'payment_status'  => '2', // Pending status
            'slug'            => Str::slug($row['firstname'] ?? 'order') . '-' . Str::random(6),
        ];

        return new Order($data);
    }
}
