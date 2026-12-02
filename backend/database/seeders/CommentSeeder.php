<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\Comment;
use App\Models\Game;

class CommentSeeder extends Seeder
{
    public function run(): void
    {
        $games = Game::all();
        
        $dummies = [
            ['name' => 'ShadowGamer', 'comment' => 'Absolute masterpiece! The graphics are next level.', 'rating' => 5],
            ['name' => 'ProPlayer99', 'comment' => 'Is it just me or is the final boss too easy?', 'rating' => 4],
            ['name' => 'NeonDrifter', 'comment' => 'Best game of 2026 hands down. 10/10', 'rating' => 5],
            ['name' => 'GhostProtocol', 'comment' => 'Loving the core servers, zero lag!', 'rating' => 5],
            ['name' => 'PixelKnight', 'comment' => 'Can\'t wait for the DLC!', 'rating' => 4],
        ];

        foreach ($games as $game) {
            foreach ($dummies as $dummy) {
                Comment::create([
                    'game_id' => $game->id,
                    'name' => $dummy['name'],
                    'comment' => $dummy['comment'],
                    'rating' => $dummy['rating'],
                    'email' => strtolower($dummy['name']) . '@hub.com'
                ]);
            }
        }
    }
}
