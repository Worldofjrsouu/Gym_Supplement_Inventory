<?php
namespace App\Http\Controllers;

use App\Models\Product;
use Illuminate\Support\Facades\DB;

class InventoryController extends Controller
{
    public function index()
    {
        // All products for the raw table (preserves existing display)
        $products = Product::with('supplier')->orderBy('product_name', 'asc')->get();

        // Aggregated stock list — consolidates duplicate product records
        $stockList = Product::leftJoin('suppliers', 'products.supplier_id', '=', 'suppliers.id')
            ->select(
                DB::raw('MIN(products.id) as id'),
                'products.product_name',
                'products.brand',
                'products.category',
                'products.supplier_id',
                'suppliers.supplier_name',
                DB::raw('suppliers.supplier_name as supplier'),
                DB::raw('SUM(products.stock_quantity) as total_stock'),
                DB::raw('MIN(products.low_stock_threshold) as low_stock_threshold'),
                'products.selling_price',
                'products.purchase_price',
                DB::raw('MIN(products.expiration_date) as nearest_expiry'),
                DB::raw('COUNT(*) as record_count')
            )
            ->groupBy(
                'products.product_name',
                'products.brand',
                'products.category',
                'products.supplier_id',
                'suppliers.supplier_name',
                'products.selling_price',
                'products.purchase_price'
            )
            ->orderBy('products.product_name')
            ->get();

        $totalProducts = $stockList->count();

        $lowStock = $stockList->filter(function ($item) {
            return $item->total_stock > 0 &&
                $item->total_stock <= $item->low_stock_threshold;
        })->count();

        $outOfStock = $stockList->filter(function ($item) {
            return $item->total_stock <= 0;
        })->count();

        $expired = $stockList->filter(function ($item) {
            return $item->nearest_expiry &&
                $item->nearest_expiry < now()->toDateString();
        })->count();

        $totalUnits = $stockList->sum('total_stock');

        $totalStockValue = $stockList->sum(function ($item) {
            return $item->total_stock * $item->selling_price;
        });

        return view('inventory.index', compact(
            'products',
            'stockList',
            'totalProducts',
            'totalUnits',
            'totalStockValue',
            'lowStock',
            'outOfStock',
            'expired'
        ));
    }
}
