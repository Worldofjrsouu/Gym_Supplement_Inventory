<?php

namespace App\Http\Controllers;

use App\Http\Controllers\Controller;
use App\Models\Product;
use App\Models\Supplier;
use Illuminate\Http\Request;

class ProductController extends Controller
{
    public function index(Request $request)
    {
        $search = $request->input('search');

        $products = Product::query()
            ->with('supplier')
            ->when($search, function ($query, $search) {
                $query->where('product_name', 'like', "%{$search}%")
                      ->orWhere('brand', 'like', "%{$search}%")
                      ->orWhere('category', 'like', "%{$search}%");
            })
            ->latest()
            ->paginate(15)
            ->withQueryString();

        return view('products.index', compact('products', 'search'));
    }

    public function create()
    {
        $suppliers = Supplier::orderBy('supplier_name')->get();
        return view('products.create', compact('suppliers'));
    }

    public function store(Request $request)
    {
        $validated = $request->validate([
            'product_name'       => 'required|string|max:255',
            'brand'              => 'nullable|string|max:255',
            'category'           => 'required|string|max:255',
            'supplier_id'        => 'nullable|exists:suppliers,id',
            'purchase_price'     => 'required|numeric|min:0',
            'selling_price'      => 'required|numeric|min:0',
            'stock_quantity'     => 'required|integer|min:0',
            'low_stock_threshold'=> 'required|integer|min:0',
            'expiration_date'    => 'nullable|date',
        ]);

        Product::create($validated);

        return redirect()->route('products.index')
            ->with('success', 'Product added successfully!');
    }

    public function show(Product $product)
    {
        $product->load(['supplier', 'inventoryTransactions']);
        return view('products.show', compact('product'));
    }

    public function edit(Product $product)
    {
        $suppliers = Supplier::orderBy('supplier_name')->get();
        return view('products.edit', compact('product', 'suppliers'));
    }

    public function update(Request $request, Product $product)
    {
        $validated = $request->validate([
            'product_name'       => 'required|string|max:255',
            'brand'              => 'nullable|string|max:255',
            'category'           => 'required|string|max:255',
            'supplier_id'        => 'nullable|exists:suppliers,id',
            'purchase_price'     => 'required|numeric|min:0',
            'selling_price'      => 'required|numeric|min:0',
            'stock_quantity'     => 'required|integer|min:0',
            'low_stock_threshold'=> 'required|integer|min:0',
            'expiration_date'    => 'nullable|date',
        ]);

        $product->update($validated);

        return redirect()->route('products.index')
            ->with('success', 'Product updated successfully!');
    }

    public function destroy(Product $product)
    {
        $product->delete();

        return redirect()->route('products.index')
            ->with('success', 'Product deleted successfully!');
    }
}
