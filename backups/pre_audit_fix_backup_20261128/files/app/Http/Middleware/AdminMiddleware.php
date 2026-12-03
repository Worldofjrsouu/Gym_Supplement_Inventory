<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Symfony\Component\HttpFoundation\Response;

class AdminMiddleware
{
    public function handle(Request $request, Closure $next): Response
    {
        if (!Auth::check()) {
            return redirect('/login');
        }

        if (Auth::user()->role !== 'admin') {
            if (Auth::user()->role === 'staff') {
                return redirect()->route('staff.dashboard');
            }
            abort(403, 'Access denied. Admin privileges required.');
        }

        return $next($request);
    }
}
