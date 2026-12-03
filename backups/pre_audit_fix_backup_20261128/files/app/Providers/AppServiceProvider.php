<?php

namespace App\Providers;

use Illuminate\Support\ServiceProvider;
use Illuminate\Pagination\Paginator;
use Illuminate\Support\Facades\View;
use Illuminate\Support\Facades\Schema;
use Illuminate\Support\Carbon;
use App\Models\Product;

class AppServiceProvider extends ServiceProvider
{
    /**
     * Register any application services.
     */
    public function register(): void
    {
        //
    }

    /**
     * Bootstrap any application services.
     */
    public function boot(): void
    {
        Paginator::defaultView('vendor.pagination.custom');
        Paginator::defaultSimpleView('vendor.pagination.custom');

        View::composer('*', function ($view) {
            $alerts = [
                'lowStock' => 0,
                'outOfStock' => 0,
                'expired' => 0,
                'total' => 0,
                'items' => [],
            ];

            try {
                if (Schema::hasTable('products')) {
                    $lowStock = Product::where('stock_quantity', '>', 0)
                        ->whereColumn('stock_quantity', '<=', 'low_stock_threshold')
                        ->count();

                    $outOfStock = Product::where('stock_quantity', '<=', 0)->count();

                    $today = Carbon::today()->toDateString();
                    $expired = Product::whereNotNull('expiration_date')
                        ->where('expiration_date', '<', $today)
                        ->count();

                    $items = [];
                    if ($outOfStock > 0) {
                        $items[] = [
                            'level' => 'danger',
                            'title' => 'Out of Stock Alert',
                            'text' => "{$outOfStock} supplement(s) are at 0 quantity and need immediate restocking.",
                            'link' => route('inventory.index'),
                        ];
                    }

                    if ($lowStock > 0) {
                        $items[] = [
                            'level' => 'warning',
                            'title' => 'Low Stock Warning',
                            'text' => "{$lowStock} supplement(s) have reached or fallen below low stock threshold.",
                            'link' => route('inventory.index'),
                        ];
                    }

                    if ($expired > 0) {
                        $items[] = [
                            'level' => 'danger',
                            'title' => 'Expiration Warning',
                            'text' => "{$expired} supplement(s) have passed their expiration date.",
                            'link' => route('inventory.index'),
                        ];
                    }

                    $alerts = [
                        'lowStock' => $lowStock,
                        'outOfStock' => $outOfStock,
                        'expired' => $expired,
                        'total' => $lowStock + $outOfStock + $expired,
                        'items' => $items,
                    ];
                }
            } catch (\Throwable $e) {
                // Graceful fallback
            }

            $view->with('globalAlerts', $alerts);
        });
    }
}
