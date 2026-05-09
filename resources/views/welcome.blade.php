<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CORE GAMING HUB | Ultimate Pro Portal</title>
    
    <link href="https://fonts.googleapis.com/css2?family=Orbitron:wght@400;900&family=Poppins:wght@300;500;700&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://unpkg.com/aos@2.3.1/dist/aos.css" rel="stylesheet">
    <link href="{{ asset('assets/css/background.css') }}" rel="stylesheet">
    
    <style>
        :root {
            --neon-cyan: #00f2ff;
            --neon-purple: #bc13fe;
            --neon-red: #ff4757;
            --premium-gold: #ffd700;
            --bg-dark: #010812;
            --glass-bg: rgba(255, 255, 255, 0.03);
            --card-border: rgba(0, 242, 255, 0.15);
        }
        body { 
            background: #010812;
            color: #e0e6ed; 
            font-family: 'Poppins', sans-serif; 
            overflow-x: hidden; 
        }
        ::-webkit-scrollbar { width: 6px; }
        ::-webkit-scrollbar-thumb { background: var(--neon-cyan); border-radius: 10px; }
        
        /* Navbar & Hero */
        .navbar { background: rgba(2, 12, 27, 0.95); backdrop-filter: blur(20px); border-bottom: 1px solid var(--neon-cyan); padding: 10px 0; z-index: 1000; }
        .navbar-brand img { height: 45px; margin-right: 12px; filter: drop-shadow(0 0 5px var(--neon-cyan)); }
        .navbar-brand span { font-family: 'Orbitron', sans-serif; font-weight: 900; background: linear-gradient(to right, var(--neon-cyan), var(--neon-purple)); background-clip: text; -webkit-background-clip: text; -webkit-text-fill-color: transparent; font-size: 1.5rem; letter-spacing: 2px; }
        .hero { padding: 140px 0 60px; text-align: center; background: radial-gradient(circle at top, rgba(0, 242, 255, 0.12), transparent); }
        .hero h1 { font-family: 'Orbitron', sans-serif; font-size: 4rem; font-weight: 900; text-shadow: 0 0 20px rgba(0, 242, 255, 0.3); animation: neonPulse 2s infinite alternate; }
        @keyframes neonPulse { from { text-shadow: 0 0 10px rgba(0, 242, 255, 0.2); } to { text-shadow: 0 0 30px rgba(0, 242, 255, 0.6); } }
        
        .search-container { max-width: 600px; margin: 40px auto; }
        #gameSearch { background: rgba(255, 255, 255, 0.05); border: 1px solid var(--card-border); border-radius: 50px; color: white; padding: 15px 30px; transition: 0.3s; }
        #gameSearch::placeholder { color: white; opacity: 0.7; }
        #gameSearch:focus { box-shadow: 0 0 20px rgba(0, 242, 255, 0.3); border-color: var(--neon-cyan); background: rgba(255, 255, 255, 0.08); outline: none; }
        
        /* Section Title */
        .section-header { margin: 80px 0 40px; text-align: center; }
        .section-title { font-family: 'Orbitron', sans-serif; font-size: 2rem; border-bottom: 2px solid var(--neon-cyan); padding-bottom: 10px; display: inline-block; text-transform: uppercase; letter-spacing: 3px; text-shadow: 0 0 10px rgba(0, 242, 255, 0.2); }
        
        /* Card Styles */
        .game-card { 
            background: var(--glass-bg); 
            border: 1px solid var(--card-border); 
            border-radius: 20px; 
            overflow: hidden; 
            transition: transform 0.1s ease-out, border-color 0.4s, box-shadow 0.4s;
            height: 100%; 
            position: relative; 
            transform-style: preserve-3d;
            perspective: 1000px;
        }
        .game-card:hover { 
            border-color: var(--neon-cyan); 
            box-shadow: 0 15px 40px rgba(0, 242, 255, 0.2); 
            z-index: 10; 
        }
        .img-wrapper { position: relative; overflow: hidden; }
        .img-wrapper img { height: 220px; width: 100%; object-fit: cover; transition: 0.6s; }
        .game-card:hover img { transform: scale(1.08); filter: brightness(70%); }
        
        /* Badges */
        .price-badge { position: absolute; top: 15px; right: 15px; padding: 4px 12px; border-radius: 6px; font-size: 0.75rem; font-weight: 700; z-index: 2; border: 1px solid rgba(255,255,255,0.2); backdrop-filter: blur(5px); }
        .bg-success { background: rgba(0, 200, 83, 0.8) !important; color: white !important; border-color: #00c853 !important; }
        .bg-warning { background: rgba(255, 171, 0, 0.9) !important; color: #000 !important; border-color: #ffab00 !important; }
        .category-label { position: absolute; bottom: 10px; left: 15px; background: rgba(0, 0, 0, 0.85); border: 1px solid var(--neon-cyan); color: var(--neon-cyan); padding: 4px 12px; border-radius: 6px; font-size: 0.65rem; font-weight: 700; z-index: 2; text-transform: uppercase; }
        
        .game-card h4, .game-card h5 { color: #ffffff !important; font-weight: 700; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
        .btn-download { 
            background: transparent; 
            color: var(--neon-cyan); 
            border: 2px solid var(--neon-cyan); 
            font-weight: 700; 
            border-radius: 10px; 
            transition: 0.4s cubic-bezier(0.4, 0, 0.2, 1);
            font-family: 'Orbitron', sans-serif; 
            text-transform: uppercase;
        }
        .btn-download:hover { 
            background: var(--neon-cyan); 
            color: #000; 
            box-shadow: 0 0 20px var(--neon-cyan); 
        }
        
        /* Premium State */
        .btn-premium-active {
            background: linear-gradient(45deg, #ffd700, #ffcc33, #e6b800) !important;
            border-color: #ffd700 !important;
            color: #000 !important;
            box-shadow: 0 0 30px rgba(255, 215, 0, 0.8) !important;
            animation: goldPulse 1.5s infinite alternate;
        }
        @keyframes goldPulse {
            from { box-shadow: 0 0 20px rgba(255, 215, 0, 0.6); transform: scale(1); }
            to { box-shadow: 0 0 40px rgba(255, 215, 0, 0.9); transform: scale(1.05); }
        }
        
        /* Ultra Card specifics */
        .ultra-card:hover { border-color: var(--neon-red); box-shadow: 0 15px 40px rgba(255, 71, 87, 0.2); }
        .ultra-card .category-label { border-color: var(--neon-red); color: var(--neon-red); }
        .ultra-card .btn-download { border-color: var(--neon-red); color: var(--neon-red); }
        .ultra-card .btn-download:hover:not(.btn-premium-active) { background: var(--neon-red); color: #fff; box-shadow: 0 0 20px var(--neon-red); }
        
        /* Professional HUD Overlay */
        .hud-overlay {
            position: absolute; top: 0; left: 0; width: 100%; height: 100%;
            background: radial-gradient(circle at center, transparent 0%, rgba(0,0,0,0.4) 100%);
            pointer-events: none; z-index: 5;
        }
        .hud-corner {
            position: absolute; width: 40px; height: 40px; border: 2px solid rgba(0,242,255,0.3);
            z-index: 6;
        }
        .hud-tl { top: 40px; left: 40px; border-right: 0; border-bottom: 0; }
        .hud-tr { top: 40px; right: 40px; border-left: 0; border-bottom: 0; }
        .hud-bl { bottom: 40px; left: 40px; border-right: 0; border-top: 0; }
        .hud-br { bottom: 40px; right: 40px; border-left: 0; border-top: 0; }
        
        .carousel-indicators [data-bs-target] {
            width: 100px; height: 4px; border-radius: 2px;
            background-color: rgba(255,255,255,0.2); margin: 0 5px;
            border: none; position: relative; overflow: hidden;
        }
        .carousel-indicators .active::after {
            content: ''; position: absolute; top: 0; left: 0; height: 100%; width: 0;
            background: var(--neon-cyan); animation: progBar 5s linear forwards;
        }
        @keyframes progBar { from { width: 0; } to { width: 100%; } }

        .ultra-caption {
            text-shadow: 0 0 20px rgba(0,0,0,0.8);
            transform: translateY(20px); opacity: 0; transition: all 0.8s ease;
        }
        .active .ultra-caption { transform: translateY(0); opacity: 1; }
        
        footer { padding: 60px 0; border-top: 1px solid var(--card-border); margin-top: 100px; background: rgba(0,0,0,0.2); }
    </style>
</head>
<body>

    <div class="bg-system">
        <div class="mesh-gradient"></div>
        <div class="hex-grid"></div>
        <!-- Dynamic Light Streaks -->
        <div class="light-streak" style="left: 10%; animation-delay: 0s;"></div>
        <div class="light-streak" style="left: 30%; animation-delay: 2s; height: 250px;"></div>
        <div class="light-streak" style="left: 60%; animation-delay: 5s;"></div>
        <div class="light-streak" style="left: 85%; animation-delay: 1s; height: 200px;"></div>
    </div>

    <nav class="navbar sticky-top">
        <div class="container">
            <a class="navbar-brand d-flex align-items-center" href="#">
                <img src="{{ asset('assets/images/logo.png') }}" alt="Logo"> 
                <span>CORE GAMING HUB</span>
            </a>
            <div class="ms-auto d-flex align-items-center">
                @auth
                    <div class="dropdown me-2">
                        <button class="btn btn-outline-info rounded-pill dropdown-toggle fw-bold px-3 py-1 d-flex align-items-center" type="button" data-bs-toggle="dropdown" aria-expanded="false" style="border-width: 2px;">
                            <i class="bi bi-person-circle me-2"></i> {{ auth()->user()->name }}
                        </button>
                        <ul class="dropdown-menu dropdown-menu-end bg-dark border-info border-opacity-50 mt-2 shadow-lg" style="border-radius: 12px; min-width: 200px;">
                            <li><a class="dropdown-item text-white py-2" href="{{ route('profile') }}"><i class="bi bi-gear-fill me-2 text-info"></i> Profile Settings</a></li>
                            @if(auth()->user()->role === 'admin')
                            <li><a class="dropdown-item text-white py-2" href="{{ route('admin.dashboard') }}"><i class="bi bi-shield-lock-fill me-2 text-danger"></i> Admin Command Center</a></li>
                            @endif
                            <li><hr class="dropdown-divider border-secondary"></li>
                            <li>
                                <form action="{{ route('logout') }}" method="POST">
                                    @csrf
                                    <input type="hidden" name="email" value="{{ auth()->user()->email }}">
                                    <button type="submit" class="dropdown-item text-danger py-2 fw-bold"><i class="bi bi-box-arrow-right me-2"></i> Terminate Session</button>
                                </form>
                            </li>
                        </ul>
                    </div>
                @else
                    <a href="{{ url('signup') }}" class="btn btn-info rounded-pill px-4 me-2">Sign Up</a>
                    <a href="{{ url('login') }}" class="btn btn-outline-info rounded-pill px-4">Login</a>
                @endauth
            </div>
        </div>
    </nav>
    
    <div id="heroCarousel" class="carousel slide carousel-fade vh-100" data-bs-ride="carousel" data-bs-interval="5000">
        <!-- Digital HUD Overlay -->
        <div class="hud-overlay"></div>
        <div class="hud-corner hud-tl"></div>
        <div class="hud-tr hud-corner"></div>
        <div class="hud-bl hud-corner"></div>
        <div class="hud-br hud-corner"></div>

        <!-- Progress Indicators -->
        <div class="carousel-indicators" style="z-index: 15; bottom: 40px;">
            <button type="button" data-bs-target="#heroCarousel" data-bs-slide-to="0" class="active" aria-current="true" aria-label="Slide 1"></button>
            <button type="button" data-bs-target="#heroCarousel" data-bs-slide-to="1" aria-label="Slide 2"></button>
            <button type="button" data-bs-target="#heroCarousel" data-bs-slide-to="2" aria-label="Slide 3"></button>
        </div>

        <div class="carousel-inner h-100">
            <!-- Slide 1: Wukong -->
            <div class="carousel-item active h-100">
                <video autoplay muted loop playsinline class="position-absolute top-0 start-0 w-100 h-100 object-fit-cover" style="opacity: 0.5;">
                    <source src="{{ asset('assets/videos/wukong.mp4') }}" type="video/mp4">
                </video>
                <div class="carousel-caption d-flex flex-column h-100 align-items-center justify-content-center" style="z-index: 10;">
                    <div class="ultra-caption text-center">
                        <h1 class="display-1 fw-bold mb-0">ELITE <span style="color: var(--neon-cyan);">COLLECTION</span></h1>
                        <p class="lead opacity-75 mb-4 text-uppercase tracking-widest" style="letter-spacing: 5px;">Black Myth: Wukong</p>
                    </div>
                </div>
            </div>
            <!-- Slide 2: GTA V -->
            <div class="carousel-item h-100">
                <video autoplay muted loop playsinline class="position-absolute top-0 start-0 w-100 h-100 object-fit-cover" style="opacity: 0.5;">
                    <source src="{{ asset('assets/videos/GTA V.mp4') }}" type="video/mp4">
                </video>
                <div class="carousel-caption d-flex flex-column h-100 align-items-center justify-content-center" style="z-index: 10;">
                    <div class="ultra-caption text-center">
                        <h1 class="display-1 fw-bold mb-0">URBAN <span style="color: var(--neon-red);">LEGENDS</span></h1>
                        <p class="lead opacity-75 mb-4 text-uppercase tracking-widest" style="letter-spacing: 5px;">Grand Theft Auto V</p>
                    </div>
                </div>
            </div>
            <!-- Slide 3: Valorant -->
            <div class="carousel-item h-100">
                <video autoplay muted loop playsinline class="position-absolute top-0 start-0 w-100 h-100 object-fit-cover" style="opacity: 0.5;">
                    <source src="{{ asset('assets/videos/Valorant.mp4') }}" type="video/mp4">
                </video>
                <div class="carousel-caption d-flex flex-column h-100 align-items-center justify-content-center" style="z-index: 10;">
                    <div class="ultra-caption text-center">
                        <h1 class="display-1 fw-bold mb-0">TACTICAL <span style="color: var(--neon-purple);">STRIKE</span></h1>
                        <p class="lead opacity-75 mb-4 text-uppercase tracking-widest" style="letter-spacing: 5px;">Valorant</p>
                    </div>
                </div>
            </div>
        </div>
        
        <!-- Search Overlay (Fixed Position) -->
        <div class="position-absolute top-50 start-50 translate-middle w-100" style="z-index: 20; margin-top: 150px;">
            <div class="container text-center">
                <div class="search-container mx-auto" style="max-width: 600px; background: rgba(0,0,0,0.3); backdrop-filter: blur(5px); border-radius: 50px; padding: 5px;">
                    <input type="text" id="gameSearch" class="form-control border-0 bg-transparent text-white" placeholder="SEARCH THE HUB...">
                </div>
            </div>
        </div>
    </div>

    <div class="container pb-5">
        @if(isset($categories) && count($categories) > 0)
            @foreach($categories as $category => $games)
            <div class="section-header" data-aos="fade-up">
                @php
                    $parts = explode(' ', $category);
                    $lastPart = array_pop($parts);
                    $firstPart = implode(' ', $parts);
                @endphp
                <h2 class="section-title" @if($category == '4K Ultra HD') style="color: var(--neon-red); border-color: var(--neon-red);" @endif>
                    {{ $firstPart }} <span>{{ $lastPart }}</span>
                </h2>
                <p class="mt-2 text-info small">Displaying top popular games out of {{ $games->count() }} titles</p>
            </div>
            
            <!-- TOP 3 POPULAR GAMES (Always Visible) -->
            <div class="row g-4 justify-content-center">
                @foreach($games->take(3) as $index => $game)
                <div class="col-lg-4 col-md-6 col-sm-12 game-item" data-aos="fade-up" data-aos-delay="{{ $index * 100 }}">
                    <div class="card game-card {{ $game->type == 'ultra' ? 'ultra-card' : '' }}">
                        <div class="img-wrapper">
                            <span class="price-badge {{ $game->is_free ? 'bg-success' : 'bg-warning' }}">
                                {{ $game->is_free ? 'FREE' : 'PREMIUM - $' . number_format($game->price, 2) }}
                            </span>
                            <span class="category-label">{{ $game->category }}</span>
                            <img src="{{ asset($game->image_path) }}" alt="{{ $game->title }}" onerror="this.src='https://placehold.co/400x240/020c1b/00f2ff.png?text={{ urlencode($game->title) }}'">
                        </div>
                        <div class="card-body p-4 text-center">
                            <h4 class="fw-bold mb-2" title="{{ $game->title }}">{{ $game->title }}</h4>
                            <p class="text-secondary small mb-3">Popularity: #{{ $game->popularity }} | Ratings: 4.8/5</p>
                                <div class="d-flex gap-2 w-100 mt-3">
                                    <a href="{{ route('game.show', $game->id) }}" class="btn btn-outline-info w-50 py-2 btn-sm fw-bold" style="border-radius: 10px;">
                                        <i class="bi bi-info-circle"></i> Info
                                    </a>
                                    <a href="{{ route('game.checkout', $game->id) }}" class="btn btn-download w-50 py-2 btn-sm fw-bold {{ !$game->is_free ? 'btn-play-now' : '' }}" data-premium="{{ !$game->is_free ? 'true' : 'false' }}">
                                        <i class="bi bi-download"></i> Get
                                    </a>
                                </div>
                        </div>
                    </div>
                </div>
                @endforeach
            </div>

            <!-- REMAINING GAMES (Expandable in sets of 3) -->
            @if($games->count() > 3)
            <div class="row g-4 mt-2 justify-content-center remaining-games-container" id="extraCat{{ $loop->index }}">
                @foreach($games->skip(3) as $index => $game)
                <div class="col-lg-4 col-md-6 col-sm-12 game-item extra-game d-none mt-4">
                    <div class="card game-card {{ $game->type == 'ultra' ? 'ultra-card' : '' }}">
                        <div class="img-wrapper">
                            <span class="price-badge {{ $game->is_free ? 'bg-success' : 'bg-warning' }}">
                                {{ $game->is_free ? 'FREE' : 'PREMIUM - $' . number_format($game->price, 2) }}
                            </span>
                            <span class="category-label">{{ $game->category }}</span>
                            <img src="{{ asset($game->image_path) }}" alt="{{ $game->title }}" onerror="this.src='https://placehold.co/400x240/020c1b/00f2ff.png?text={{ urlencode($game->title) }}'">
                        </div>
                        <div class="card-body p-4 text-center">
                            <h4 class="fw-bold mb-2" title="{{ $game->title }}">{{ $game->title }}</h4>
                            <p class="text-secondary small mb-3">Popularity: #{{ $game->popularity }} | Ratings: 4.8/5</p>
                                <div class="d-flex gap-2 w-100 mt-3">
                                    <a href="{{ route('game.show', $game->id) }}" class="btn btn-outline-info w-50 py-2 btn-sm fw-bold" style="border-radius: 10px;">
                                        <i class="bi bi-info-circle"></i> Info
                                    </a>
                                    <a href="{{ route('game.checkout', $game->id) }}" class="btn btn-download w-50 py-2 btn-sm fw-bold {{ !$game->is_free ? 'btn-play-now' : '' }}" data-premium="{{ !$game->is_free ? 'true' : 'false' }}">
                                        <i class="bi bi-download"></i> Get
                                    </a>
                                </div>
                        </div>
                    </div>
                </div>
                @endforeach
            </div>
            
            <div class="text-center mt-5 m-auto w-100">
                <button class="btn btn-outline-info load-more-btn px-5 py-2" style="border-radius: 30px; font-weight: 700; letter-spacing: 2px; text-transform: uppercase;" type="button" data-target="extraCat{{ $loop->index }}">
                    More Games +
                </button>
            </div>
            @endif

            @if(!$loop->last)
                <hr style="border-color: rgba(0,242,255,0.2); margin: 60px 0;">
            @endif
            @endforeach
        @else
            <div class="text-center mt-5" data-aos="fade-up">
                <h3>No games found in the database.</h3>
                <p>Ensure your MySQL server is running and the database is seeded.</p>
            </div>
        @endif
    </div>

    <!-- Modal Removed: Replaced with dedicated Game Details Page -->

    <footer data-aos="fade-in">
        <div class="container text-center">
            <h5 class="fw-bold mb-3">CORE GAMING HUB</h5>
            <p class="mb-0 opacity-50">© 2026 Level Up Your World. All Rights Reserved.</p>
            <p class="small text-info mt-2">Dynamic Database Driven Version</p>
        </div>
    </footer>

    <!-- Bootstrap Bundle with Popper (Required for Collapse) -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <!-- AOS JS -->
    <script src="https://unpkg.com/aos@2.3.1/dist/aos.js"></script>
    <script>
        AOS.init({ duration: 800, once: true, offset: 50 });

        // Show All Logic
        document.querySelectorAll('.load-more-btn').forEach(btn => {
            btn.addEventListener('click', function() {
                const targetId = this.getAttribute('data-target');
                const container = document.getElementById(targetId);
                const hiddenGames = container.querySelectorAll('.extra-game.d-none');
                
                if (hiddenGames.length > 0) {
                    // Show ALL hidden games in this category immediately
                    hiddenGames.forEach(game => game.classList.remove('d-none'));
                    
                    setTimeout(() => AOS.refresh(), 100);
                    
                    this.innerHTML = 'Less Games -';
                    this.classList.replace('btn-outline-info', 'btn-info');
                    this.classList.add('text-dark');
                } else {
                    // Hide all extra games
                    container.querySelectorAll('.extra-game').forEach(game => {
                        game.classList.add('d-none');
                    });
                    this.innerHTML = 'More Games +';
                    this.classList.replace('btn-info', 'btn-outline-info');
                    this.classList.remove('text-dark');
                    setTimeout(() => AOS.refresh(), 100);
                    
                    // Scroll back to category title
                    container.previousElementSibling.scrollIntoView({behavior: 'smooth', block: 'center'});
                }
            });
        });

        // 3D Tilt Logic
        function handleTilt(e) {
            const card = e.currentTarget;
            const rect = card.getBoundingClientRect();
            const x = e.clientX - rect.left;
            const y = e.clientY - rect.top;
            
            const centerX = rect.width / 2;
            const centerY = rect.height / 2;
            
            const rotateX = (centerY - y) / 10;
            const rotateY = (x - centerX) / 10;
            
            card.style.transform = `perspective(1000px) rotateX(${rotateX}deg) rotateY(${rotateY}deg) scale3d(1.05, 1.05, 1.05)`;
        }

        function resetTilt(e) {
            const card = e.currentTarget;
            card.style.transform = `perspective(1000px) rotateX(0deg) rotateY(0deg) scale3d(1, 1, 1)`;
        }

        document.querySelectorAll('.game-card').forEach(card => {
            card.addEventListener('mousemove', handleTilt);
            card.addEventListener('mouseleave', resetTilt);
        });

        // Modal logic removed.

        // Premium Button Logic (Golden)
        document.querySelectorAll('.btn-play-now').forEach(btn => {
            btn.addEventListener('click', function(e) {
                if(this.getAttribute('data-premium') === 'true') {
                    this.classList.add('btn-premium-active');
                    this.innerHTML = '<i class="bi bi-star-fill"></i> Download Unlocked!';
                }
            });
        });

        // Search Logic
        document.getElementById('gameSearch').addEventListener('input', function() {
            let filter = this.value.toLowerCase();
            let items = document.querySelectorAll('.game-item');
            
            items.forEach(item => {
                let title = item.querySelector('.fw-bold').innerText.toLowerCase();
                if (title.includes(filter)) {
                    item.style.display = "block";
                    item.style.opacity = "1";
                    item.style.transform = "scale(1)";
                } else {
                    item.style.display = "none";
                    item.style.opacity = "0";
                    item.style.transform = "scale(0.8)";
                }
            });
        });
    </script>
</body>
</html>
