@extends('layouts.app')

@section('content')
<style>
    :root {
        --inventory-blue: #2563eb;
        --inventory-dark: #0f172a;
        --inventory-bg: #f1f5f9;
    }

    .inventory-page {
        min-height: 100vh;
        background: var(--inventory-bg);
        padding: 30px;
        font-family: Arial, sans-serif;
    }

    html.dark .inventory-page, body.dark-mode .inventory-page {
        background: #090d16 !important;
        color: #f8fafc !important;
    }
    html.dark .inventory-stat-card, body.dark-mode .inventory-stat-card,
    html.dark .inventory-panel, body.dark-mode .inventory-panel,
    html.dark .inventory-table-card, body.dark-mode .inventory-table-card {
        background: #131c2e !important;
        border-color: #223049 !important;
        color: #f8fafc !important;
    }
    html.dark .inventory-header h1, body.dark-mode .inventory-header h1,
    html.dark .inventory-table-header h2, body.dark-mode .inventory-table-header h2,
    html.dark .inventory-stat-card h2, body.dark-mode .inventory-stat-card h2,
    html.dark .inventory-stat-card .stat-value, body.dark-mode .inventory-stat-card .stat-value,
    html.dark .product-title, body.dark-mode .product-title {
        color: #f8fafc !important;
    }
    html.dark .inventory-stat-card.low .stat-value, body.dark-mode .inventory-stat-card.low .stat-value {
        color: #f59e0b !important;
    }
    html.dark .inventory-stat-card.out .stat-value, body.dark-mode .inventory-stat-card.out .stat-value {
        color: #ef4444 !important;
    }
    html.dark .inventory-header p, body.dark-mode .inventory-header p,
    html.dark .inventory-stat-card p, body.dark-mode .inventory-stat-card p {
        color: #94a3b8 !important;
    }
    html.dark .inventory-table, body.dark-mode .inventory-table {
        background: #131c2e !important;
        color: #f8fafc !important;
    }
    html.dark .inventory-table th, body.dark-mode .inventory-table th {
        background: #0b1120 !important;
        color: #94a3b8 !important;
        border-color: #223049 !important;
    }
    html.dark .inventory-table td, body.dark-mode .inventory-table td {
        border-color: #223049 !important;
        color: #e2e8f0 !important;
    }
    html.dark .inventory-table tr:hover td, body.dark-mode .inventory-table tr:hover td {
        background: #1b263d !important;
    }
    html.dark .inventory-table tr:nth-child(even) td, body.dark-mode .inventory-table tr:nth-child(even) td {
        background: #0f1829;
    }
    html.dark .inventory-table tr:nth-child(even):hover td, body.dark-mode .inventory-table tr:nth-child(even):hover td {
        background: #1b263d !important;
    }
    html.dark .inventory-search input, body.dark-mode .inventory-search input {
        background: #0b1120 !important;
        color: #f8fafc !important;
        border-color: #223049 !important;
    }
    html.dark .dup-badge, body.dark-mode .dup-badge {
        background: rgba(37, 99, 235, 0.2) !important;
        color: #60a5fa !important;
    }
    html.dark .category-badge, body.dark-mode .category-badge {
        background: rgba(37, 99, 235, 0.25) !important;
        color: #60a5fa !important;
    }
    html.dark tfoot td, body.dark-mode tfoot td {
        background: #0b1120 !important;
        border-color: #223049 !important;
        color: #f8fafc !important;
    }

    .inventory-header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        flex-wrap: wrap;
        gap: 20px;
        margin-bottom: 30px;
    }

    .inventory-header h1 {
        font-size: 30px;
        font-weight: 700;
        color: var(--inventory-dark);
        margin: 0;
    }

    .inventory-header p {
        color: #64748b;
        margin-top: 8px;
    }

    .inventory-stats {
        display: grid;
        grid-template-columns: repeat(3, minmax(0, 1fr));
        gap: 20px;
        margin-bottom: 30px;
    }

    .inventory-stat-card {
        background: white;
        padding: 24px;
        border-radius: 16px;
        box-shadow: 0 4px 15px rgba(15, 23, 42, 0.05);
    }

    .inventory-stat-card h3 {
        color: #64748b;
        font-size: 14px;
        margin-bottom: 12px;
    }

    .inventory-stat-card .stat-value {
        font-size: 30px;
        font-weight: 700;
        color: var(--inventory-dark);
    }

    .inventory-stat-card.low .stat-value {
        color: #d97706;
    }

    .inventory-stat-card.out .stat-value {
        color: #dc2626;
    }

    .inventory-table-card {
        background: white;
        border-radius: 16px;
        padding: 24px;
        box-shadow: 0 4px 15px rgba(15, 23, 42, 0.05);
    }

    .inventory-table-header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        flex-wrap: wrap;
        gap: 15px;
        margin-bottom: 20px;
    }

    .inventory-table-header h2 {
        font-size: 20px;
        font-weight: 700;
        color: var(--inventory-dark);
        margin: 0;
    }

    .inventory-search {
        display: flex;
        gap: 10px;
        flex-wrap: wrap;
    }

    .inventory-search input {
        padding: 10px 14px;
        border: 1px solid #cbd5e1;
        border-radius: 8px;
        min-width: 220px;
        outline: none;
    }

    .inventory-search input:focus {
        border-color: var(--inventory-blue);
    }

    .inventory-search button {
        background: var(--inventory-blue);
        color: white;
        border: none;
        padding: 10px 18px;
        border-radius: 8px;
        cursor: pointer;
        font-weight: 600;
    }

    .inventory-table-wrapper {
        width: 100%;
        overflow-x: auto;
    }

    .inventory-table {
        width: 100%;
        border-collapse: collapse;
        min-width: 700px;
    }

    .inventory-table th {
        text-align: left;
        padding: 15px;
        color: #64748b;
        background: #f8fafc;
        font-size: 15px;
        font-weight: 700;
        text-transform: uppercase;
        letter-spacing: 0.5px;
    }

    .inventory-table td {
        padding: 16px 15px;
        border-bottom: 1px solid #e2e8f0;
        color: #334155;
        font-size: 16px;
    }

    .inventory-table tbody tr:nth-child(even) {
        background: #f9fafb;
    }

    .inventory-table tr:hover {
        background: #f0f4ff;
    }

    .stock-badge {
        display: inline-block;
        padding: 6px 12px;
        border-radius: 20px;
        font-size: 13px;
        font-weight: 700;
    }

    .stock-good {
        background: #dcfce7;
        color: #15803d;
    }

    .stock-low {
        background: #fef3c7;
        color: #b45309;
    }

    .stock-out {
        background: #fee2e2;
        color: #b91c1c;
    }

    .category-badge {
        display: inline-block;
        background: #eff6ff;
        color: #2563eb;
        padding: 5px 10px;
        border-radius: 6px;
        font-size: 13px;
        font-weight: 600;
    }

    .dup-badge {
        display: inline-block;
        background: #e0f2fe;
        color: #0369a1;
        padding: 3px 8px;
        border-radius: 5px;
        font-size: 13px;
        font-weight: 700;
        margin-left: 6px;
    }

    .inventory-empty {
        text-align: center;
        padding: 35px;
        color: #64748b;
        font-size: 14px;
    }

    .inventory-pagination {
        margin-top: 20px;
    }

    .inventory-pagination svg,
    .inventory-page nav[role="navigation"] svg {
        width: 14px !important;
        height: 14px !important;
        max-width: 14px !important;
        max-height: 14px !important;
        display: inline-block !important;
        vertical-align: middle !important;
    }

    @media (max-width: 768px) {
        .inventory-page {
            padding: 18px;
        }

        .inventory-stats {
            grid-template-columns: 1fr;
            gap: 14px;
        }

        .inventory-header h1 {
            font-size: 30px;
        }

        .inventory-table-header h2 {
            font-size: 18px;
        }

        .inventory-table-card {
            padding: 16px;
        }

        .inventory-search {
            width: 100%;
        }

        .inventory-search input {
            width: 100%;
            min-width: 0;
            font-size: 16px;
        }

        .inventory-table th {
            padding: 12px 14px;
            font-size: 15px;
        }

        .inventory-table td {
            padding: 12px 14px;
            font-size: 16px;
        }
    }
</style>

<div class="inventory-page">

    <div class="inventory-header">
        <div>
            <h1>Inventory Management</h1>
            <p>Monitor product stocks and inventory levels.</p>
        </div>
    </div>

    <div class="inventory-stats">
        <div class="inventory-stat-card">
            <h3>Total Products</h3>
            <div class="stat-value">{{ $totalProducts ?? 0 }}</div>
        </div>

        <div class="inventory-stat-card low">
            <h3>Low Stock Products</h3>
            <div class="stat-value">{{ $lowStockProducts ?? 0 }}</div>
        </div>

        <div class="inventory-stat-card out">
            <h3>Out of Stock</h3>
            <div class="stat-value">{{ $outOfStockProducts ?? 0 }}</div>
        </div>
    </div>

    <div class="inventory-table-card">
        <div class="inventory-table-header">
            <h2>📋 Product Stock List</h2>

            <form action="{{ route('staff.inventory.index') }}" method="GET" class="inventory-search">
                <input
                    type="text"
                    name="search"
                    placeholder="Search product..."
                    value="{{ request('search') }}"
                >

                <button type="submit">Search</button>
            </form>
        </div>

        <div class="inventory-table-wrapper">
            <table class="inventory-table">
                <thead>
                    <tr>
                        <th>#</th>
                        <th>Product Name</th>
                        <th>Brand</th>
                        <th>Category</th>
                        <th>Stock Quantity</th>
                        <th>Selling Price</th>
                        <th>Stock Status</th>
                    </tr>
                </thead>

                <tbody>
                    @forelse ($stockList as $index => $item)
                        <tr>
                            <td>{{ $stockList->firstItem() + $index }}</td>

                            <td>
                                <strong>{{ $item->product_name ?? 'Unnamed Product' }}</strong>
                                @if ($item->record_count > 1)
                                    <span class="dup-badge" title="{{ $item->record_count }} duplicate records aggregated">{{ $item->record_count }} records</span>
                                @endif
                            </td>

                            <td>{{ $item->brand ?? 'N/A' }}</td>

                            <td>
                                <span class="category-badge">{{ $item->category ?? 'N/A' }}</span>
                            </td>

                            <td><strong>{{ number_format($item->total_stock) }}</strong> units</td>

                            <td>₱{{ number_format($item->selling_price, 2) }}</td>

                            <td>
                                @if (($item->total_stock ?? 0) <= 0)
                                    <span class="stock-badge stock-out">
                                        Out of Stock
                                    </span>
                                @elseif (($item->total_stock ?? 0) <= ($item->low_stock_threshold ?? 10))
                                    <span class="stock-badge stock-low">
                                        Low Stock
                                    </span>
                                @else
                                    <span class="stock-badge stock-good">
                                        In Stock
                                    </span>
                                @endif
                            </td>
                        </tr>
                    @empty
                        <tr>
                            <td colspan="7" class="inventory-empty">
                                No inventory products found.
                            </td>
                        </tr>
                    @endforelse
                </tbody>
            </table>
        </div>

        <div class="inventory-pagination">
            {{ $stockList->links('vendor.pagination.custom') }}
        </div>
    </div>

</div>
@endsection
