<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\DB;

class DatabaseSeeder extends Seeder
{
    public function run(): void
    {
        // Clear all existing games
        \Illuminate\Support\Facades\DB::statement('SET FOREIGN_KEY_CHECKS=0;');
        \Illuminate\Support\Facades\DB::table('game_images')->truncate();
        \Illuminate\Support\Facades\DB::table('games')->truncate();
        \Illuminate\Support\Facades\DB::statement('SET FOREIGN_KEY_CHECKS=1;');

        $categories = [
            'Action & Adventure' => [
                ['title' => 'Grand Theft Auto V', 'official_link' => 'https://www.rockstargames.com/gta-v', 'image' => 'assets/images/gta_v.png'],
                ['title' => 'Red Dead Redemption 2', 'official_link' => 'https://www.rockstargames.com/reddeadredemption2/', 'image' => 'assets/images/rdr2.png'],
                ['title' => 'Assassin\'s Creed Valhalla', 'official_link' => 'https://www.ubisoft.com/en-us/game/assassins-creed/valhalla', 'image' => 'assets/images/sa1.png'],
                ['title' => 'The Witcher 3: Wild Hunt', 'official_link' => 'https://thewitcher.com/en/witcher3', 'image' => 'assets/images/witcher3.png'],
                ['title' => 'Ghost of Tsushima', 'official_link' => 'https://www.suckerpunch.com/category/games/ghost-of-tsushima/', 'image' => 'assets/images/sa2.png'],
                ['title' => 'Horizon Zero Dawn', 'official_link' => 'https://www.guerrilla-games.com/games/horizon-zero-dawn', 'image' => 'assets/images/horizon_fw.png'],
                ['title' => 'Elden Ring', 'official_link' => 'https://en.bandainamcoent.eu/elden-ring/elden-ring', 'image' => 'assets/images/elden_ring.png'],
                ['title' => 'Cyberpunk 2077', 'official_link' => 'https://www.cyberpunk.net/', 'image' => 'assets/images/cyberpunk.png'],
                ['title' => 'Spider-Man 2', 'official_link' => 'https://insomniac.games/game/marvels-spider-man-2/', 'image' => 'assets/images/spider man 2.jpg'],
                ['title' => 'God of War', 'official_link' => 'https://www.playstation.com/en-us/games/god-of-war/', 'image' => 'assets/images/god_of_war.png']
            ],
            'RPG & Strategy' => [
                ['title' => 'Baldur\'s Gate 3', 'official_link' => 'https://baldursgate3.game/', 'image' => 'assets/images/baldurs_gate_3.png'],
                ['title' => 'Final Fantasy XIV', 'official_link' => 'https://www.finalfantasyxiv.com/', 'image' => 'assets/images/ffxiv.png'],
                ['title' => 'Persona 5 Royal', 'official_link' => 'https://atlus.com/p5r/', 'image' => 'assets/images/r1.png'],
                ['title' => 'Dragon Age: Inquisition', 'official_link' => 'https://www.ea.com/games/dragon-age/dragon-age-inquisition', 'image' => 'assets/images/r2.png'],
                ['title' => 'Divinity: Original Sin 2', 'official_link' => 'https://divinity.game/', 'image' => 'assets/images/r3.png'],
                ['title' => 'Civilization VI', 'official_link' => 'https://civilization.com/', 'image' => 'assets/images/civ6.png'],
                ['title' => 'Age of Empires IV', 'official_link' => 'https://www.ageofempires.com/games/age-of-empires-iv/', 'image' => 'assets/images/aoe4.png'],
                ['title' => 'Crusader Kings III', 'official_link' => 'https://www.paradoxinteractive.com/games/crusader-kings-iii/about', 'image' => 'assets/images/s1.png'],
                ['title' => 'Stellaris', 'official_link' => 'https://www.paradoxinteractive.com/games/stellaris/about', 'image' => 'assets/images/s2.png'],
                ['title' => 'XCOM 2', 'official_link' => 'https://xcom.com/', 'image' => 'assets/images/xcom_2.png']
            ],
            'Sports & Racing' => [
                ['title' => 'EA SPORTS FC 24', 'official_link' => 'https://www.ea.com/games/ea-sports-fc/fc-24', 'image' => 'assets/images/g1.png'],
                ['title' => 'NBA 2K24', 'official_link' => 'https://nba.2k.com/2k24/', 'image' => 'assets/images/g2.png'],
                ['title' => 'Forza Horizon 5', 'official_link' => 'https://forza.net/horizon/', 'image' => 'assets/images/forza5.png'],
                ['title' => 'F1 24', 'official_link' => 'https://www.ea.com/games/f1/f1-24', 'image' => 'assets/images/f1_24.png'],
                ['title' => 'Madden NFL 24', 'official_link' => 'https://www.ea.com/games/madden-nfl/madden-nfl-24', 'image' => 'assets/images/g3.png'],
                ['title' => 'Gran Turismo 7', 'official_link' => 'https://www.playstation.com/en-us/games/gran-turismo-7/', 'image' => 'assets/images/gt7.png'],
                ['title' => 'Asphalt 9: Legends', 'official_link' => 'https://www.gameloft.com/game/asphalt-9', 'image' => 'assets/images/asphalt_9.png'],
                ['title' => 'WWE 2K23', 'official_link' => 'https://wwe.2k.com/2k23/', 'image' => 'assets/images/g4.png'],
                ['title' => 'Need for Speed Unbound', 'official_link' => 'https://www.ea.com/games/need-for-speed/need-for-speed-unbound', 'image' => 'assets/images/nfs_unbound.png'],
                ['title' => 'Tony Hawk\'s Pro Skater 1 + 2', 'official_link' => 'https://www.tonyhawkthegame.com/', 'image' => 'assets/images/g5.png']
            ],
            'Shooters & Battle Royale' => [
                ['title' => 'Call of Duty: Warzone', 'official_link' => 'https://www.callofduty.com/warzone', 'image' => 'assets/images/cod_warzone.png'],
                ['title' => 'Apex Legends', 'official_link' => 'https://www.ea.com/games/apex-legends', 'image' => 'assets/images/apex.png'],
                ['title' => 'Fortnite', 'official_link' => 'https://www.fortnite.com/', 'image' => 'assets/images/fortnite.png'],
                ['title' => 'Valorant', 'official_link' => 'https://playvalorant.com/', 'image' => 'assets/images/valorant_3layer.png'],
                ['title' => 'Counter-Strike 2', 'official_link' => 'https://www.counter-strike.net/cs2', 'image' => 'assets/images/cs2.png'],
                ['title' => 'Overwatch 2', 'official_link' => 'https://overwatch.blizzard.com/', 'image' => 'assets/images/overwatch2.png'],
                ['title' => 'Among Us', 'official_link' => 'https://www.innersloth.com/games/among-us/', 'image' => 'assets/images/among_us.png'],
                ['title' => 'Rainbow Six Siege', 'official_link' => 'https://www.ubisoft.com/en-us/game/rainbow-six/siege', 'image' => 'assets/images/r6.png'],
                ['title' => 'Destiny 2', 'official_link' => 'https://www.bungie.net/7/en/destiny/newlight', 'image' => 'assets/images/destiny2.png'],
                ['title' => 'Warframe', 'official_link' => 'https://www.warframe.com/', 'image' => 'assets/images/warframe.png']
            ],
            '4K Ultra HD Classics' => [
                ['title' => 'Black Myth: Wukong', 'official_link' => 'https://www.heishenhua.com/', 'image' => 'assets/images/wukong_cover.png'],
                ['title' => 'Honkai: Star Rail', 'official_link' => 'https://hsr.hoyoverse.com/', 'image' => 'assets/images/Honkai Star Rail.jpg'],
                ['title' => 'Alan Wake 2', 'official_link' => 'https://www.alanwake.com/', 'image' => 'assets/images/alan_wake_2.png'],
                ['title' => 'Genshin Impact', 'official_link' => 'https://genshin.hoyoverse.com/', 'image' => 'assets/images/genshin.png'],
                ['title' => 'Diablo IV', 'official_link' => 'https://diablo4.blizzard.com/', 'image' => 'assets/images/diablo_4.png'],
                ['title' => 'Resident Evil 4', 'official_link' => 'https://www.residentevil.com/re4/', 'image' => 'assets/images/g6.png'],
                ['title' => 'Rocket League', 'official_link' => 'https://www.rocketleague.com/', 'image' => 'assets/images/rocket_league.png'],
                ['title' => 'Dota 2', 'official_link' => 'https://www.dota2.com/', 'image' => 'assets/images/dota_2.png'],
                ['title' => 'Clash of Clans', 'official_link' => 'https://supercell.com/en/games/clashofclans/', 'image' => 'assets/images/clash_of_clans.png'],
                ['title' => 'Roblox', 'official_link' => 'https://www.roblox.com/', 'image' => 'assets/images/roblox.png']
            ],
        ];

        $games = [];
        $id = 1;
        $popularity = 100;
        
        foreach ($categories as $category => $categoryGames) {
            foreach ($categoryGames as $idx => $game) {
                $isFree = ($idx % 3 === 0);
                $isUnder1GB = in_array($game['title'], ['Among Us', 'Roblox', 'Rocket League', 'Stardew Valley']);
                $size = $isUnder1GB ? rand(200, 800) : rand(15000, 150000); // sizes in MB
                $downloadLink = $isUnder1GB ? 'downloads/games/' . \Illuminate\Support\Str::slug($game['title']) . '.zip' : null;
                
                $games[] = [
                    'id' => $id++,
                    'title' => $game['title'],
                    'category' => $category,
                    'image_path' => $game['image'],
                    'type' => ($category === '4K Ultra HD Classics') ? 'ultra' : 'standard',
                    'is_free' => $isFree,
                    'price' => $isFree ? null : rand(19, 69) + 0.99,
                    'popularity' => $popularity--,
                    'official_link' => $game['official_link'],
                    'info' => 'Experience the thrill of ' . $game['title'] . '! Packed with intense action, stunning visuals, and incredible gameplay. System requirements vary.',
                    'images' => $game['image'],
                    'file_size_mb' => (string)$size,
                    'download_link' => $downloadLink,
                    'created_at' => now(),
                    'updated_at' => now(),
                ];
            }
        }

        DB::table('games')->insert($games);

        // --- Demo Data for Admin Dashboard ---
        
        // 1. Create 10 Fake Users
        $userEmails = [
            'rahul.v@example.com', 'priya.sharma@gaming.in', 'amit.kumar@core.com', 
            'sneha.patel@web.com', 'vikram.rathore@hub.in', 'ananya.iyer@play.com',
            'rohit.mehta@example.com', 'divya.nair@gaming.in', 'karan.jain@core.com', 'tanvi.gill@web.com'
        ];
        $userNames = ['Rahul V', 'Priya Sharma', 'Amit Kumar', 'Sneha Patel', 'Vikram Rathore', 'Ananya Iyer', 'Rohit Mehta', 'Divya Nair', 'Karan Jain', 'Tanvi Gill'];
        
        $users = [];
        for ($i = 0; $i < 10; $i++) {
            $users[] = [
                'id' => $i + 2, // Start from 2 as Admin or first user might be 1
                'name' => $userNames[$i],
                'email' => $userEmails[$i],
                'password' => \Illuminate\Support\Facades\Hash::make('123456'),
                'contact' => '+91 98765' . rand(10000, 99999),
                'role' => 'user',
                'created_at' => now()->subDays(rand(1, 5)),
                'updated_at' => now(),
            ];
        }
        DB::table('users')->insert($users);

        // 2. Create 10 Fake Activity Logs
        $activityLogs = [];
        $types = ['LOGIN', 'LOGOUT', 'LOGIN', 'LOGOUT', 'LOGIN'];
        for ($i = 0; $i < 15; $i++) {
            $activityLogs[] = [
                'user_id' => rand(2, 11),
                'type' => $types[rand(0, 4)],
                'time' => now()->subHours(rand(1, 48)),
                'created_at' => now(),
                'updated_at' => now(),
            ];
        }
        DB::table('activity_logs')->insert($activityLogs);

        // 3. Create 10 Fake Purchases
        $purchases = [];
        $gameTitles = ['Grand Theft Auto V', 'Cyberpunk 2077', 'Elden Ring', 'Spider-Man 2', 'NBA 2K24', 'FIFA 24', 'Call of Duty', 'Valorant', 'Minecraft', 'God of War'];
        for ($i = 0; $i < 10; $i++) {
            $purchases[] = [
                'game_title' => $gameTitles[$i],
                'customer_name' => $userNames[$i],
                'email' => $userEmails[$i],
                'contact' => '+91 98765' . rand(10000, 99999),
                'price' => rand(29, 69) . '.99',
                'official_link' => 'https://example.com',
                'created_at' => now()->subHours(rand(1, 72)),
                'updated_at' => now(),
            ];
        }
        DB::table('purchases')->insert($purchases);
    }
}
