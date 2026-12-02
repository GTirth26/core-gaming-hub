<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\DB;
use App\Models\Game;

class UserImagesSeeder extends Seeder
{
    public function run(): void
    {
        $manualMap = [
            "Grand Theft Auto V" => ["gta 1.jpeg", "gta 2.jpeg", "gta 3.jpeg", "gta 4.jpeg", "gta 5.jpeg", "gta 6.jpeg"],
            "Red Dead Redemption 2" => ["rdr 1.jpeg", "rdr 2.jpeg", "rdr 3.jpeg", "rdr 4.jpeg", "rdr 5.jpeg", "rdr 6.jpeg"],
            "Assassin's Creed Valhalla" => ["ac 1.jpeg", "ac 2.jpeg", "ac 3.jpeg", "ac 4.jpeg", "ac 5.jpeg", "ac 6.jpeg"],
            "The Witcher 3: Wild Hunt" => ["the witcher 3 1.jpeg", "the witcher 3 2.jpeg", "the witcher 3 3.jpeg", "the witcher 3 4.jpeg", "the witcher 3 5.jpeg", "the witcher 3 6.jpeg"],
            "Ghost of Tsushima" => ["got 1.jpeg", "got 2.jpeg", "got 3.jpeg", "got 4.jpeg", "got 5.jpeg", "got 6.jpeg"],
            "Horizon Zero Dawn" => ["horizon.jpeg", "horizon 2.jpeg", "horizon 3.jpeg", "horizon 4.jpeg", "horizon 5.jpeg", "horizon 6.jpeg"],
            "Elden Ring" => ["elden ring.jpeg", "elden ring 2.jpeg", "elden ring 3.jpeg", "elden ring 4.jpeg", "elden ring 5.jpeg", "elden ring 6.jpeg"],
            "Cyberpunk 2077" => ["syberpunk.jpeg", "syberpunk 2.jpeg", "syberpunk 3.jpeg", "syberpunk 4.jpeg", "syberpunk 5.jpg", "syberpunk 6.jpeg"]
        ];

        DB::statement('SET FOREIGN_KEY_CHECKS=0;');
        DB::table('game_images')->truncate();
        DB::statement('SET FOREIGN_KEY_CHECKS=1;');

        foreach ($manualMap as $title => $images) {
            $game = Game::where('title', $title)->first();
            if ($game) {
                foreach ($images as $img) {
                    DB::table('game_images')->insert([
                        'game_id' => $game->id,
                        'image_url' => 'assets/images/' . $img,
                        'created_at' => now(),
                        'updated_at' => now(),
                    ]);
                }
            }
        }
    }
}
