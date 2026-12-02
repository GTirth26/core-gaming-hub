<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\Purchase;

class PurchaseController extends Controller
{
    public function store(Request $request)
    {
        $request->validate([
            'game_title' => 'required',
            'customer_name' => 'required',
            'email' => 'required|email',
            'contact' => 'required',
            'official_link' => 'required'
        ]);

        Purchase::create([
            'game_title' => $request->game_title,
            'customer_name' => $request->customer_name,
            'email' => $request->email,
            'contact' => $request->contact,
            'price' => $request->price,
            'official_link' => $request->official_link,
            'redirect_choice' => $request->redirect_choice
        ]);

        if ($request->redirect_choice === 'official') {
            return redirect($request->official_link);
        }

        return redirect('/?name=' . urlencode($request->customer_name) . '&email=' . urlencode($request->email))->with('success', 'Form submitted successfully!');
    }
}
