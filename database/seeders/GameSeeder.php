<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\File;
use App\Models\Game;

class GameSeeder extends Seeder
{
    public function run(): void
    {
        $imagesPath = public_path('assets/images');
        if (!File::exists($imagesPath)) {
            return;
        }

        $files = File::files($imagesPath);

        $gamesPool = [];

        foreach ($files as $file) {
            $filename = $file->getFilename();
            $nameWithoutExt = $file->getFilenameWithoutExtension();
            
            // Skip logo and unnecessary assets
            if (in_array(strtolower($nameWithoutExt), ['logo', 'favicon', 'background', 'logo-neon'])) {
                continue;
            }

            // Beautiful Title formatting
            $title = ucwords(str_replace(['_', '-'], ' ', $nameWithoutExt));
            $title = trim(str_ireplace([' Neon', ' Cover'], '', $title));

            if(empty($title)) continue;

            $category = 'Action & Adventure';
            $type = 'standard';
            $lowerName = strtolower($nameWithoutExt);

            // Exact 5 Categories mapping
            if (str_contains($lowerName, 'f1') || str_contains($lowerName, 'asphalt') || str_contains($lowerName, 'forza') || str_contains($lowerName, 'motogp') || str_contains($lowerName, 'drift') || str_contains($lowerName, 'nfs') || str_contains($lowerName, 'crew') || str_contains($lowerName, 'gt7') || str_contains($lowerName, 'rocket')) {
                $category = 'Racing & Sports';
            } elseif (str_contains($lowerName, 'dota') || str_contains($lowerName, 'aoe') || str_contains($lowerName, 'civ') || str_contains($lowerName, 'starcraft') || str_contains($lowerName, 'clash') || str_contains($lowerName, 'roblox')) {
                $category = 'Strategy & RPG';
            } elseif (str_contains($lowerName, 'wukong') || str_contains($lowerName, 'cyberpunk') || str_contains($lowerName, 'gta') || str_contains($lowerName, 'rdr2') || str_contains($lowerName, 'witcher') || str_contains($lowerName, 'g2') || str_contains($lowerName, 'g5') || str_contains($lowerName, 'g3')) {
                $type = 'ultra';
                $category = '4K Ultra HD';
            } elseif (str_contains($lowerName, 'cod') || str_contains($lowerName, 'valorant') || str_contains($lowerName, 'fortnite') || str_contains($lowerName, 'apex') || str_contains($lowerName, 'overwatch') || str_contains($lowerName, 'cs2') || str_contains($lowerName, 'destiny') || str_contains($lowerName, 'r6') || str_contains($lowerName, 'g4') || str_contains($lowerName, 'g6')) {
                $category = 'Shooters & Survival';
            }

            $isFree = rand(0, 1) == 1;
            $price = $isFree ? null : (rand(1, 6) * 10 - 0.01);
            $popularity = rand(10, 100);

            $gamesPool[$category][] = [
                'title' => $title,
                'image_path' => 'assets/images/' . $filename,
                'type' => $type,
                'is_free' => $isFree,
                'price' => $price,
                'popularity' => $popularity
            ];
        }

        // Enforce exactly 10 games per category
        foreach ($gamesPool as $catName => $games) {
            $count = 0;
            // Add unique games first
            foreach ($games as $g) {
                if ($count >= 10) break;
                Game::create([
                    'title' => $g['title'],
                    'category' => $catName,
                    'image_path' => $g['image_path'],
                    'type' => $g['type'],
                    'is_free' => $g['is_free'],
                    'price' => $g['price'],
                    'popularity' => $g['popularity']
                ]);
                $count++;
            }
            
            // Duplicate randomly if less than 10
            while($count < 10 && count($games) > 0) {
                $g = $games[array_rand($games)];
                Game::create([
                    'title' => trim($g['title']) . " II",
                    'category' => $catName,
                    'image_path' => $g['image_path'],
                    'type' => $g['type'],
                    'is_free' => $g['is_free'],
                    'price' => $g['price'],
                    'popularity' => rand(10, 100)
                ]);
                $count++;
            }
        }
    }
}
