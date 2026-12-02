<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\DB;
use App\Models\Game;
use Illuminate\Support\Str;

class DownloadMissingImagesSeeder extends Seeder
{
    public function run(): void
    {
        $games = Game::all();
        $baseDir = public_path('assets/images/gallery');

        if (!file_exists($baseDir)) {
            mkdir($baseDir, 0777, true);
        }

        foreach ($games as $game) {
            // Check if game already has images in DB
            $imageCount = DB::table('game_images')->where('game_id', $game->id)->count();
            
            if ($imageCount >= 6) {
                // Already has images (like the 8 local sets)
                continue;
            }

            echo "Downloading 6 images for: " . $game->title . "\n";
            $query = urlencode($game->title . ' gameplay high quality');
            $searchUrl = "https://images.search.yahoo.com/search/images?p={$query}";

            $ch = curl_init();
            curl_setopt($ch, CURLOPT_URL, $searchUrl);
            curl_setopt($ch, CURLOPT_RETURNTRANSFER, true);
            curl_setopt($ch, CURLOPT_USERAGENT, 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36');
            $html = curl_exec($ch);
            curl_close($ch);

            // Extract image URLs using regex
            preg_match_all("/<img src='(https:\/\/tse[0-9]\.mm\.bing\.net[^']+)'/", $html, $matches);

            if (!empty($matches[1])) {
                $imageUrls = array_slice($matches[1], 0, 6);
                
                $gameSlug = Str::slug($game->title);
                $gameDir = $baseDir . '/' . $gameSlug;
                
                if (!file_exists($gameDir)) {
                    mkdir($gameDir, 0777, true);
                }

                foreach ($imageUrls as $index => $imgUrl) {
                    $imgData = @file_get_contents($imgUrl);
                    if ($imgData !== false) {
                        $fileName = "{$gameSlug}_{$index}.jpg";
                        $savePath = $gameDir . '/' . $fileName;
                        file_put_contents($savePath, $imgData);

                        $dbPath = "assets/images/gallery/{$gameSlug}/{$fileName}";
                        
                        DB::table('game_images')->insert([
                            'game_id' => $game->id,
                            'image_url' => $dbPath,
                            'created_at' => now(),
                            'updated_at' => now(),
                        ]);
                    }
                }
                echo "Success!\n";
            } else {
                // Fallback if scraping fails: use the game's main poster repeatedly
                echo "Failed to scrape, using fallback poster\n";
                for ($i = 0; $i < 6; $i++) {
                    DB::table('game_images')->insert([
                        'game_id' => $game->id,
                        'image_url' => $game->image_path,
                        'created_at' => now(),
                        'updated_at' => now(),
                    ]);
                }
            }
            
            // Sleep slightly to avoid rate limit
            usleep(500000); 
        }
    }
}
