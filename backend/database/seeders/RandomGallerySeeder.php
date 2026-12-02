<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\DB;
use App\Models\Game;
use Illuminate\Support\Facades\File;

class RandomGallerySeeder extends Seeder
{
    public function run(): void
    {
        $games = Game::all();
        
        // Define the 8 games that already have their specific images perfectly mapped
        $excludeGames = [
            'Grand Theft Auto V', 'Red Dead Redemption 2', "Assassin's Creed Valhalla",
            'The Witcher 3: Wild Hunt', 'Ghost of Tsushima', 'Horizon Zero Dawn',
            'Elden Ring', 'Cyberpunk 2077'
        ];

        // Gather all image files from public/assets/images
        $imagePath = public_path('assets/images');
        $allFiles = File::files($imagePath);
        
        $validImages = [];
        // We will exclude files that belong to the 8 games so they remain exclusive
        $excludedKeywords = ['gta', 'rdr', 'ac ', 'witcher', 'got ', 'horizon', 'elden', 'syberpunk', 'logo'];

        foreach ($allFiles as $file) {
            $filename = strtolower($file->getFilename());
            $ext = $file->getExtension();
            
            if (in_array($ext, ['jpg', 'jpeg', 'png'])) {
                $isExcluded = false;
                foreach ($excludedKeywords as $keyword) {
                    if (str_contains($filename, $keyword)) {
                        $isExcluded = true;
                        break;
                    }
                }
                
                if (!$isExcluded) {
                    $validImages[] = 'assets/images/' . $file->getFilename();
                }
            }
        }

        // Now fix the galleries for the remaining 42 games
        foreach ($games as $game) {
            if (in_array($game->title, $excludeGames)) {
                // Skip the properly mapped games
                continue;
            }

            // Remove existing duplicate/fallback images for this game
            DB::table('game_images')->where('game_id', $game->id)->delete();

            // Always add the game's own cover image as the FIRST image in gallery
            $gameGallery = [$game->image_path];

            // Pick 5 random DISTINCT images from the valid pool to complete the 6
            $randomKeys = array_rand($validImages, 5);
            foreach ($randomKeys as $key) {
                $gameGallery[] = $validImages[$key];
            }

            // Insert these 6 unique paths into the database for this game
            foreach ($gameGallery as $imgUrl) {
                DB::table('game_images')->insert([
                    'game_id' => $game->id,
                    'image_url' => $imgUrl,
                    'created_at' => now(),
                    'updated_at' => now(),
                ]);
            }
            
            echo "Assigned 6 distinct images for {$game->title}\n";
        }
    }
}
