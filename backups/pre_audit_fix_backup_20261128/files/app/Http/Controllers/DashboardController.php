<?php

namespace App\Http\Controllers;

use App\Models\Product;
use App\Models\Supplier;
use Illuminate\Support\Carbon;

class DashboardController extends Controller
{
    public function index()
    {
        $totalProducts = Product::count();
        $totalSuppliers = Supplier::count();
        $totalStockUnits = Product::sum('stock_quantity') ?? 0;

        $lowStockProducts = Product::where('stock_quantity', '>', 0)
            ->whereColumn('stock_quantity', '<=', 'low_stock_threshold')
            ->count();

        $outOfStockCount = Product::where('stock_quantity', '<=', 0)->count();

        $today = Carbon::today()->toDateString();
        $expiredCount = Product::whereNotNull('expiration_date')
            ->where('expiration_date', '<', $today)
            ->count();

        // Total inventory asset valuation based on purchase price
        $inventoryValue = Product::selectRaw('SUM(stock_quantity * purchase_price) as total')
            ->value('total') ?? 0;

        // Estimated retail value of on-hand inventory
        $retailValue = Product::selectRaw('SUM(stock_quantity * selling_price) as total')
            ->value('total') ?? 0;

        // Recently registered / cataloged supplements
        $recentProducts = Product::latest()->take(6)->get();

        // Critical stock replenishment list (Out of stock or low stock supplements)
        $criticalStockList = Product::where('stock_quantity', '<=', 0)
            ->orWhereColumn('stock_quantity', '<=', 'low_stock_threshold')
            ->orderBy('stock_quantity', 'asc')
            ->take(6)
            ->get();

        return view('dashboard', compact(
            'totalProducts',
            'totalSuppliers',
            'totalStockUnits',
            'lowStockProducts',
            'outOfStockCount',
            'expiredCount',
            'inventoryValue',
            'retailValue',
            'recentProducts',
            'criticalStockList'
        ));
    }
}
