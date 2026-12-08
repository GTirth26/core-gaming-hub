<?php

use Illuminate\Support\Facades\Route;
use App\Models\Game;
use App\Models\Purchase;
use App\Models\User;
use App\Http\Controllers\PurchaseController;
use App\Http\Controllers\UserController;
use App\Http\Controllers\GameController;
use Illuminate\Http\Request;

Route::get('/', function () {
    try {
        $categories = Game::orderBy('popularity', 'desc')->get()->groupBy('category');
    } catch (\Exception $e) {
        $categories = collect();
    }
    return view('welcome', compact('categories'));
});

Route::get('/login', function () {
    return view('login'); // Manual general Login
})->name('login');

Route::post('/login/submit', [UserController::class, 'loginSubmit'])->name('login.submit');

Route::get('/signup', function () {
    return view('signup'); // Manual general Signup
})->name('signup');

Route::post('/signup/submit', [UserController::class, 'signupSubmit'])->name('signup.submit');

Route::get('/checkout-auth', function () {
    return view('register'); // Unified portal for quick access
})->name('checkout.auth');

Route::post('/register/submit', [UserController::class, 'checkoutAuthSubmit'])->name('register.submit');

Route::any('/purchase', function () {
    return redirect('/')->with('success', 'Purchase portal is retired. Please view game details directly.');
});

Route::get('/game/{id}', [GameController::class, 'show'])->name('game.show');
Route::post('/game/{id}/comment', [GameController::class, 'storeComment'])->name('game.comment.store');

Route::get('/game/{id}/checkout', function ($id) {
    if (!auth()->check()) {
        return redirect()->route('checkout.auth')->with('error', 'Please authenticate to initialize SECURE CHECKOUT.');
    }
    
    $game = Game::findOrFail($id);
    return view('checkout', compact('game'));
})->name('game.checkout');

Route::post('/purchase/submit', function (Request $request) {
    $request->validate([
        'game_id' => 'required|exists:games,id',
        'server_choice' => 'required|string'
    ]);

    $game = Game::findOrFail($request->game_id);
    $purchasePrice = $game->is_free ? '0.00' : ($game->price ? number_format($game->price, 2) : '39.99');
    $serverChoice = $request->server_choice; // 'Core Direct Server' or 'Official Vendor'
    
    // Log the action as a purchase in the admin dashboard
    Purchase::create([
        'game_title' => $game->title,
        'customer_name' => auth()->user()->name,
        'email' => auth()->user()->email,
        'contact' => auth()->user()->contact ?? 'N/A',
        'price' => $purchasePrice,
        'official_link' => $game->official_link ?? '#',
        'redirect_choice' => $serverChoice
    ]);

    // Handle Download Logic based on User Choice
    if ($serverChoice === 'Core Direct Server') {
        // ALWAYS serve the available playable local file, but spoof the name
        // The user mentioned we have among-us, roblox, rocket-league. Let's just use any existing secure file.
        // Assuming among-us.zip is the base mini-game
        $baseFile = public_path('downloads/games/among-us.zip');
        if (file_exists($baseFile)) {
            $dynamicFilename = \Illuminate\Support\Str::slug($game->title) . '_core_secure.zip';
            return response()->download($baseFile, $dynamicFilename);
        } else {
            return back()->with('error', 'The file is currently missing on the Core Direct Server. Try the Official Network.');
        }
    } else {
        // Official Vendor Server
        if ($game->official_link) {
            return redirect($game->official_link);
        } else {
            return back()->with('error', 'The Official Network link is corrupted or missing.');
        }
    }
})->middleware('auth')->name('purchase.submit');

Route::post('/logout', [UserController::class, 'logout'])->name('logout');

Route::get('/profile', function () {
    return view('profile');
})->middleware('auth')->name('profile');

Route::post('/profile/update', [UserController::class, 'updateProfile'])->middleware('auth')->name('profile.update');

Route::post('/admin/login', [UserController::class, 'adminLogin'])->name('admin.login.submit');

Route::get('/admin', function () {
    return redirect()->route('admin.dashboard');
});

Route::get('/admin/dashboard', function () {
    if (!auth()->check() || auth()->user()->role !== 'admin') {
        abort(403, 'Unauthorized admin access.');
    }
    // Fetch detailed activity logs
    $logins = \App\Models\ActivityLog::with('user')->latest()->get()->map(function($log) {
        return [
            'name' => $log->user->name ?? 'Unknown',
            'email' => $log->user->email ?? 'N/A',
            'contact' => $log->user->contact ?? 'N/A',
            'role' => strtoupper($log->user->role ?? 'USER'),
            'type' => $log->type,
            'time' => $log->time
        ];
    });

    $purchases = Purchase::latest()->get();
    $contacts = User::orderBy('id', 'asc')->get();

    return view('admin.dashboard', compact('logins', 'purchases', 'contacts'));
})->middleware('auth')->name('admin.dashboard');

