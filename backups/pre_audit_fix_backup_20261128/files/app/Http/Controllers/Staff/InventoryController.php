<?php

namespace App\Http\Controllers\Staff;

use App\Http\Controllers\Controller;
use App\Models\Product;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class InventoryController extends Controller
{
    /**
     * Display inventory monitoring for staff.
     */
    public function index(Request $request)
    {
        $search = $request->input('search');

        // Aggregated stock list — consolidates duplicate product records
        $stockListQuery = Product::leftJoin('suppliers', 'products.supplier_id', '=', 'suppliers.id')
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
            ->orderBy('products.product_name');

        if ($search) {
            $stockListQuery->where('products.product_name', 'like', '%' . $search . '%');
        }

        $stockList = $stockListQuery->paginate(10)->withQueryString();

        $totalProducts = Product::select('product_name', 'brand')
            ->groupBy('product_name', 'brand')
            ->get()
            ->count();

        $lowStockProducts = Product::leftJoin('suppliers', 'products.supplier_id', '=', 'suppliers.id')
            ->select(
                DB::raw('SUM(products.stock_quantity) as total_stock'),
                DB::raw('MIN(products.low_stock_threshold) as low_stock_threshold')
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
            ->havingRaw('SUM(products.stock_quantity) > 0 AND SUM(products.stock_quantity) <= MIN(products.low_stock_threshold)')
            ->get()
            ->count();

        $outOfStockProducts = Product::leftJoin('suppliers', 'products.supplier_id', '=', 'suppliers.id')
            ->select(
                DB::raw('SUM(products.stock_quantity) as total_stock')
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
            ->havingRaw('SUM(products.stock_quantity) <= 0')
            ->get()
            ->count();

        return view('staff.inventory.index', compact(
            'stockList',
            'search',
            'totalProducts',
            'lowStockProducts',
            'outOfStockProducts'
        ));
    }
}
