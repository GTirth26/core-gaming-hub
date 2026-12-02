<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\Game;
use App\Models\Comment;

class GameController extends Controller
{
    public function show($id)
    {
        $game = Game::with('comments')->findOrFail($id);
        
        // Generate some mock metrics for the premium feel
        $rating = number_format(rand(42, 49) / 10, 1); // 4.2 to 4.9
        $reviewsCount = $game->comments->count();
        $reviewsDisplay = $reviewsCount > 0 ? number_format($reviewsCount) : number_format(rand(1000, 50000));
        $likes = number_format(rand(5000, 150000));

        // Fetch gallery from database via the relation
        $gallery = $game->gallery->pluck('image_url')->toArray();
        if(empty($gallery)) {
            $gallery = [$game->image_path];
        }

        $comments = $game->comments;

        return view('game.show', compact('game', 'rating', 'reviewsDisplay', 'likes', 'gallery', 'comments'));
    }

    public function storeComment(Request $request, $id)
    {
        $request->validate([
            'name' => 'required|string|max:255',
            'email' => 'nullable|email|max:255',
            'comment' => 'required|string',
            'rating' => 'required|integer|min:1|max:5',
        ]);

        Comment::create([
            'game_id' => $id,
            'user_id' => auth()->id(),
            'name' => $request->name,
            'email' => $request->email,
            'comment' => $request->comment,
            'rating' => $request->rating,
        ]);

        return back()->with('success', 'Transmission Received! Your review has been saved permanently to the Core Hub.');
    }
}
