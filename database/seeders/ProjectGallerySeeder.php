<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\DB;
use App\Models\Game;
use Illuminate\Support\Facades\File;

class ProjectGallerySeeder extends Seeder
{
    public function run(): void
    {
        $projectDir = public_path('assets/images/project');
        
        if (!File::exists($projectDir)) {
            echo "Project directory not found.\n";
            return;
        }

        $directories = File::directories($projectDir);
        $games = Game::all();

        foreach ($directories as $dir) {
            $folderName = basename($dir);
            $cleanFolderName = strtolower(preg_replace('/[^a-z0-9]/', '', strtolower($folderName)));

            $matchedGame = null;

            // Manual overrides for tricky names from the list
            $overrides = [
                'wookon' => 'Black Myth: Wukong',
                'baldursgate3' => "Baldur's Gate 3",
                'personal5royal' => 'Persona 5 Royal',
                'xom2' => 'XCOM 2',
                'ageofempire' => 'Age of Empires IV',
                'dragonage' => 'Dragon Age: Inquisition',
                'finalfantasyxiv' => 'Final Fantasy XIV',
            ];

            if (array_key_exists($cleanFolderName, $overrides)) {
                $matchedGame = $games->firstWhere('title', $overrides[$cleanFolderName]);
            } else {
                foreach ($games as $game) {
                    $cleanGameTitle = strtolower(preg_replace('/[^a-z0-9]/', '', strtolower($game->title)));
                    if (str_contains($cleanGameTitle, $cleanFolderName) || str_contains($cleanFolderName, $cleanGameTitle)) {
                        $matchedGame = $game;
                        break;
                    }
                }
            }

            if ($matchedGame) {
                // Delete existing duplicate/old images for this game
                DB::table('game_images')->where('game_id', $matchedGame->id)->delete();

                $files = File::files($dir);
                $count = 0;
                foreach ($files as $file) {
                    $ext = strtolower($file->getExtension());
                    if (in_array($ext, ['jpg', 'jpeg', 'png', 'webp'])) {
                        $dbPath = 'assets/images/project/' . $folderName . '/' . $file->getFilename();
                        DB::table('game_images')->insert([
                            'game_id' => $matchedGame->id,
                            'image_url' => $dbPath,
                            'created_at' => now(),
                            'updated_at' => now(),
                        ]);
                        $count++;
                    }
                }
                echo "Mapped $count images from '$folderName' to '{$matchedGame->title}'\n";
            } else {
                echo "Could not match folder: '$folderName'\n";
            }
        }
    }
}
