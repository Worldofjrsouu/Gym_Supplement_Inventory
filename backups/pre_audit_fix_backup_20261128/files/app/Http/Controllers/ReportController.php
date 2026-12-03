<?php

namespace App\Http\Controllers;

use App\Models\Product;
use App\Models\Supplier;
use Illuminate\Http\Request;
use Illuminate\Support\Carbon;

class ReportController extends Controller
{
    public function index(Request $request)
    {
        $selectedCategory = $request->get('category', 'all');

        $query = Product::with('supplier');

        if ($selectedCategory !== 'all' && !empty($selectedCategory)) {
            $query->where('category', $selectedCategory);
        }

        $products = $query->orderBy('product_name')->get();

        // Core Management Metrics
        $totalProducts = Product::count();
        $totalStockUnits = Product::sum('stock_quantity') ?? 0;
        $totalSuppliers = Supplier::count();

        // Inventory Valuation (Cost & Retail)
        $totalInventoryCost = Product::selectRaw('SUM(stock_quantity * purchase_price) as total')
            ->value('total') ?? 0;

        $totalRetailValue = Product::selectRaw('SUM(stock_quantity * selling_price) as total')
            ->value('total') ?? 0;

        // Stock Health Statuses
        $inStockCount = Product::whereColumn('stock_quantity', '>', 'low_stock_threshold')->count();

        $lowStockCount = Product::where('stock_quantity', '>', 0)
            ->whereColumn('stock_quantity', '<=', 'low_stock_threshold')
            ->count();

        $outOfStockCount = Product::where('stock_quantity', '<=', 0)->count();

        $today = Carbon::today()->toDateString();
        $expiredCount = Product::whereNotNull('expiration_date')
            ->where('expiration_date', '<', $today)
            ->count();

        // Category Breakdown
        $categoryBreakdown = Product::selectRaw('category, COUNT(*) as count, SUM(stock_quantity) as total_units, SUM(stock_quantity * purchase_price) as total_value')
            ->groupBy('category')
            ->orderBy('total_units', 'desc')
            ->get();

        // Supplier Distribution
        $supplierBreakdown = Product::join('suppliers', 'products.supplier_id', '=', 'suppliers.id')
            ->selectRaw('products.supplier_id, suppliers.supplier_name, suppliers.supplier_name as supplier, COUNT(products.id) as count, SUM(products.stock_quantity) as total_units')
            ->groupBy('products.supplier_id', 'suppliers.supplier_name')
            ->orderBy('total_units', 'desc')
            ->get();

        // Critical Stock Replenishment List
        $replenishmentList = Product::with('supplier')
            ->where('stock_quantity', '<=', 0)
            ->orWhereColumn('stock_quantity', '<=', 'low_stock_threshold')
            ->orderBy('stock_quantity', 'asc')
            ->get();

        // Shelf-Life & Expiration Monitoring (Expiring within 60 days or expired)
        $shelfLifeAlerts = Product::with('supplier')
            ->whereNotNull('expiration_date')
            ->where('expiration_date', '<=', Carbon::today()->addDays(60)->toDateString())
            ->orderBy('expiration_date', 'asc')
            ->get();

        $allCategories = Product::distinct('category')
            ->whereNotNull('category')
            ->pluck('category');

        return view('reports.index', compact(
            'products',
            'selectedCategory',
            'allCategories',
            'totalProducts',
            'totalStockUnits',
            'totalSuppliers',
            'totalInventoryCost',
            'totalRetailValue',
            'inStockCount',
            'lowStockCount',
            'outOfStockCount',
            'expiredCount',
            'categoryBreakdown',
            'supplierBreakdown',
            'replenishmentList',
            'shelfLifeAlerts'
        ));
    }
}
