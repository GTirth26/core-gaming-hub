<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>{{ $game->title }} | CORE GAMING HUB</title>
    
    <link href="https://fonts.googleapis.com/css2?family=Orbitron:wght@400;900&family=Poppins:wght@300;500;700&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
    <link href="https://unpkg.com/aos@2.3.1/dist/aos.css" rel="stylesheet">
    <link href="{{ asset('assets/css/background.css') }}" rel="stylesheet">
    
    <style>
        :root {
            --neon-cyan: #00f2ff;
            --neon-purple: #bc13fe;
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
        
        .navbar { background: rgba(2, 12, 27, 0.95); backdrop-filter: blur(20px); border-bottom: 1px solid var(--neon-cyan); padding: 10px 0; z-index: 1000; }
        .navbar-brand img { height: 45px; margin-right: 12px; filter: drop-shadow(0 0 5px var(--neon-cyan)); }
        .navbar-brand span { font-family: 'Orbitron', sans-serif; font-weight: 900; background: linear-gradient(to right, var(--neon-cyan), var(--neon-purple)); background-clip: text; -webkit-background-clip: text; -webkit-text-fill-color: transparent; font-size: 1.5rem; letter-spacing: 2px; }
        
        /* Hero Section */
        .game-hero {
            position: relative;
            height: 60vh;
            min-height: 400px;
            background-size: cover;
            background-position: center;
            background-attachment: fixed;
            display: flex;
            align-items: flex-end;
            padding-bottom: 50px;
            border-bottom: 2px solid var(--neon-cyan);
            box-shadow: 0 10px 40px rgba(0, 242, 255, 0.2);
        }
        .hero-overlay {
            position: absolute;
            top: 0; left: 0; width: 100%; height: 100%;
            background: linear-gradient(to top, #010812 0%, rgba(1, 8, 18, 0.4) 100%);
        }
        .game-title {
            font-family: 'Orbitron', sans-serif;
            font-size: 4rem;
            font-weight: 900;
            text-shadow: 0 0 20px rgba(0, 242, 255, 0.5);
            z-index: 10;
            position: relative;
        }
        
        /* Glass Containers */
        .info-glass {
            background: var(--glass-bg);
            backdrop-filter: blur(20px);
            border: 1px solid var(--card-border);
            border-radius: 20px;
            padding: 30px;
            box-shadow: 0 15px 35px rgba(0,0,0,0.5), inset 0 0 20px rgba(0, 242, 255, 0.05);
        }
        
        /* Metrics Panel */
        .metric-box {
            text-align: center;
            padding: 20px;
            border-right: 1px solid rgba(255,255,255,0.1);
        }
        .metric-box:last-child { border-right: none; }
        .metric-value { font-size: 2rem; font-family: 'Orbitron', sans-serif; font-weight: 900; color: var(--neon-cyan); }
        .metric-label { font-size: 0.85rem; text-transform: uppercase; letter-spacing: 2px; opacity: 0.7; }

        /* Gallery Grid */
        .gallery-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
            gap: 20px;
            margin-top: 30px;
        }
        .gallery-item {
            border-radius: 12px;
            overflow: hidden;
            border: 1px solid rgba(0, 242, 255, 0.2);
            position: relative;
            cursor: pointer;
            transition: 0.3s;
        }
        .gallery-item:hover {
            transform: scale(1.03);
            border-color: var(--neon-cyan);
            box-shadow: 0 0 20px rgba(0, 242, 255, 0.3);
        }
        .gallery-img {
            width: 100%;
            height: 200px;
            object-fit: cover;
            transition: 0.5s;
        }
        
        .btn-download-main {
            background: linear-gradient(45deg, #bc13fe, #e100ff);
            color: white;
            padding: 15px 40px;
            font-size: 1.2rem;
            font-family: 'Orbitron', sans-serif;
            font-weight: 900;
            border: none;
            border-radius: 50px;
            text-transform: uppercase;
            letter-spacing: 2px;
            box-shadow: 0 0 20px rgba(188, 19, 254, 0.5);
            transition: 0.3s;
        }
        .btn-download-main:hover {
            transform: translateY(-3px) scale(1.05);
            box-shadow: 0 0 40px rgba(188, 19, 254, 0.8);
            color: white;
        }

    </style>
</head>
<body>

    <nav class="navbar sticky-top">
        <div class="container">
            <a class="navbar-brand d-flex align-items-center" href="{{ url('/') }}">
                <img src="{{ asset('assets/images/logo.png') }}" alt="Logo"> 
                <span>CORE GAMING HUB</span>
            </a>
            <div class="ms-auto">
                <a href="{{ url('/') }}" class="btn btn-outline-info rounded-pill px-4"><i class="bi bi-house-door"></i> Back to Hub</a>
            </div>
        </div>
    </nav>

    <!-- Hero Header -->
    @php
        $heroImage = str_starts_with($game->image_path, 'http') ? $game->image_path : asset($game->image_path);
    @endphp
    <header class="game-hero" style="background-image: url('{{ $heroImage }}');">
        <div class="hero-overlay"></div>
        <div class="container position-relative z-10" data-aos="fade-up">
            <span class="badge bg-danger mb-3 px-3 py-2 text-uppercase tracking-widest">{{ $game->category }}</span>
            <h1 class="game-title">{{ $game->title }}</h1>
        </div>
    </header>

    <div class="container mt-5 mb-5">
        <div class="row g-5">
            <!-- Left Column: Details & Action -->
            <div class="col-lg-8" data-aos="fade-right" data-aos-delay="100">
                <div class="info-glass mb-5">
                    <h3 class="mb-4" style="font-family: 'Orbitron', sans-serif; color: var(--neon-cyan);">Mission Briefing</h3>
                    <p class="fs-5 opacity-75 lh-lg">
                        {{ $game->info ?? 'Gear up for the ultimate digital experience. This title brings revolutionary mechanics, breathtaking graphics, and an immersive storyline guaranteed to push your rig to its limits.' }}
                    </p>
                    
                    <div class="mt-5 d-flex align-items-center justify-content-between p-4 rounded" style="background: rgba(0,0,0,0.4); border: 1px dashed var(--neon-purple);">
                        <div>
                            <h5 class="text-white mb-1"><i class="bi bi-hdd-network text-info me-2"></i> Authorized File Size</h5>
                            <h3 class="fw-bold mb-0 text-success">{{ $game->file_size_mb ? number_format((float)$game->file_size_mb, 2) . ' MB' : (rand(450, 65000) . ' MB') }}</h3>
                        </div>
                        <a href="{{ route('game.checkout', $game->id) }}" class="btn-download-main text-decoration-none">
                            <i class="bi bi-download me-2"></i> INITIATE DOWNLOAD
                        </a>
                    </div>
                </div>

                <!-- Screenshots Gallery -->
                <h3 class="mt-5 mb-4" style="font-family: 'Orbitron', sans-serif; border-bottom: 2px solid var(--neon-cyan); display: inline-block; padding-bottom: 10px;">Intel & Recon (Gallery)</h3>
                <div class="gallery-grid" data-aos="fade-up" data-aos-delay="200">
                    @foreach($gallery as $index => $imgData)
                    <div class="gallery-item">
                        @php $src = str_starts_with($imgData, 'http') ? $imgData : asset($imgData); @endphp
                        <img src="{{ $src }}" class="gallery-img" alt="Gameplay {{ $index }}">
                    </div>
                    @endforeach
                </div>
                
                <!-- Support Intel (FAQ) Section -->
                <div class="mt-5 pt-4" data-aos="fade-up" data-aos-delay="250">
                    <h3 class="mb-4" style="font-family: 'Orbitron', sans-serif; border-bottom: 2px solid var(--neon-cyan); display: inline-block; padding-bottom: 10px;">Support Intel (FAQ)</h3>
                    <div class="accordion accordion-flush" id="faqAccordion" style="background: transparent;">
                        <div class="accordion-item bg-transparent border-0 mb-3 rounded-4 overflow-hidden" style="border: 1px solid var(--card-border) !important;">
                            <h2 class="accordion-header">
                                <button class="accordion-button collapsed bg-transparent text-white fw-bold shadow-none" type="button" data-bs-toggle="collapse" data-bs-target="#faq1" style="font-family: 'Orbitron', sans-serif;">
                                    <i class="bi bi-question-circle text-info me-2"></i> HOW DO I INSTALL THIS GAME?
                                </button>
                            </h2>
                            <div id="faq1" class="accordion-collapse collapse" data-bs-parent="#faqAccordion">
                                <div class="accordion-body text-light opacity-75 small">
                                    Once you initiate the download, you will receive a secure .zip file. Extract the contents using WinRAR or 7-Zip, then run the 'Launcher.exe' to begin the setup process. No additional cracking required.
                                </div>
                            </div>
                        </div>

                        <div class="accordion-item bg-transparent border-0 mb-3 rounded-4 overflow-hidden" style="border: 1px solid var(--card-border) !important;">
                            <h2 class="accordion-header">
                                <button class="accordion-button collapsed bg-transparent text-white fw-bold shadow-none" type="button" data-bs-toggle="collapse" data-bs-target="#faq2" style="font-family: 'Orbitron', sans-serif;">
                                    <i class="bi bi-shield-check text-info me-2"></i> IS THE FILE SECURE?
                                </button>
                            </h2>
                            <div id="faq2" class="accordion-collapse collapse" data-bs-parent="#faqAccordion">
                                <div class="accordion-body text-light opacity-75 small">
                                    All files on the Core Gaming Hub are scanned by our advanced heuristic algorithms and verified for integrity. We provide direct, secure server links to ensure your system remains uncompromised.
                                </div>
                            </div>
                        </div>

                        <div class="accordion-item bg-transparent border-0 mb-3 rounded-4 overflow-hidden" style="border: 1px solid var(--card-border) !important;">
                            <h2 class="accordion-header">
                                <button class="accordion-button collapsed bg-transparent text-white fw-bold shadow-none" type="button" data-bs-toggle="collapse" data-bs-target="#faq3" style="font-family: 'Orbitron', sans-serif;">
                                    <i class="bi bi-controller text-info me-2"></i> CAN I PLAY ONLINE?
                                </button>
                            </h2>
                            <div id="faq3" class="accordion-collapse collapse" data-bs-parent="#faqAccordion">
                                <div class="accordion-body text-light opacity-75 small">
                                    Multiplayer support depends on the specific game build. Most titles support local LAN and private server connections. Check the 'Intel & Recon' gallery for specific multiplayer features.
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Interactive User Reviews Section -->
                <div class="mt-5 pt-4" data-aos="fade-up" data-aos-delay="300">
                    <h3 class="mb-4" style="font-family: 'Orbitron', sans-serif; border-bottom: 2px solid var(--neon-purple); display: inline-block; padding-bottom: 10px;">User Comms & Ratings</h3>
                    
                    <div class="info-glass p-4">
                        @if(session('success'))
                            <div class="alert alert-success bg-transparent border-success text-success mb-4" style="border-radius: 10px;">
                                <i class="bi bi-check-circle me-2"></i> {{ session('success') }}
                            </div>
                        @endif

                        <h5 class="mb-3 text-info"><i class="bi bi-chat-square-text me-2"></i> Submit Your Intel</h5>
                        <form action="{{ route('game.comment.store', $game->id) }}" method="POST">
                            @csrf
                            <input type="hidden" name="rating" id="ratingInput" value="5">
                            <div class="row">
                                <div class="col-md-6 mb-3">
                                    <label class="form-label text-secondary small text-uppercase tracking-widest">Display Name</label>
                                    <input type="text" name="name" class="form-control bg-transparent text-white" value="{{ auth()->check() ? auth()->user()->name : 'Guest' }}" placeholder="Gamer Tag" style="border: 1px solid var(--card-border); border-radius: 10px;" required>
                                </div>
                                <div class="col-md-6 mb-3">
                                    <label class="form-label text-secondary small text-uppercase tracking-widest">Mail ID (Optional)</label>
                                    <input type="email" name="email" class="form-control bg-transparent text-white" value="{{ auth()->check() ? auth()->user()->email : '' }}" placeholder="player@hub.com" style="border: 1px solid var(--card-border); border-radius: 10px;">
                                </div>
                            </div>
                            <div class="mb-3">
                                <label class="form-label text-secondary small text-uppercase tracking-widest">Rate this Title</label>
                                <div class="rating-stars" id="ratingStars" style="color: #ffd700; font-size: 1.5rem; cursor: pointer;">
                                    <i class="bi bi-star-fill star-item" data-value="1"></i>
                                    <i class="bi bi-star-fill star-item" data-value="2"></i>
                                    <i class="bi bi-star-fill star-item" data-value="3"></i>
                                    <i class="bi bi-star-fill star-item" data-value="4"></i>
                                    <i class="bi bi-star-fill star-item" data-value="5"></i>
                                </div>
                            </div>
                            <div class="mb-3">
                                <textarea name="comment" class="form-control bg-transparent text-white" rows="3" placeholder="Initialize transmission... What are your thoughts on this title?" style="border: 1px solid var(--card-border); border-radius: 10px;" required></textarea>
                            </div>
                            <button type="submit" class="btn btn-outline-info rounded-pill px-4" style="font-family: 'Orbitron', sans-serif; letter-spacing: 1px;"><i class="bi bi-send-fill me-2"></i> Broadcast</button>
                        </form>
                    </div>

                    <div class="mt-4">
                        @forelse($comments as $comment)
                        <div class="d-flex mb-3 p-3 rounded" style="background: rgba(0,0,0,0.4); border-left: 3px solid {{ $loop->index % 2 == 0 ? 'var(--neon-cyan)' : 'var(--neon-purple)' }};">
                            <div class="me-3"><i class="bi bi-person-circle fs-2 text-secondary"></i></div>
                            <div>
                                <h6 class="mb-1 text-white fw-bold">
                                    {{ $comment->name }} 
                                    @if($comment->email)
                                        <span class="ms-2 opacity-50 small fw-normal">({{ $comment->email }})</span>
                                    @endif
                                    <span class="ms-2 text-warning small">
                                        @for($i=1; $i<=5; $i++)
                                            <i class="bi bi-star{{ $i <= $comment->rating ? '-fill' : '' }}"></i>
                                        @endfor
                                    </span>
                                </h6>
                                <p class="mb-0 small text-light opacity-75">{{ $comment->comment }}</p>
                                <small class="text-secondary" style="font-size: 0.7rem;">{{ $comment->created_at->diffForHumans() }}</small>
                            </div>
                        </div>
                        @empty
                        <div class="text-center py-4 opacity-50">
                            <i class="bi bi-chat-dots fs-1 mb-2 d-block"></i>
                            <p>No transmissions found. Be the first to broadcast intel!</p>
                        </div>
                        @endforelse
                    </div>
                </div>
            </div>

            <!-- Right Column: Metrics & Rating -->
            <div class="col-lg-4" data-aos="fade-left" data-aos-delay="300">
                <div class="info-glass">
                    <h4 class="mb-4 text-center border-bottom pb-3" style="border-color: rgba(255,255,255,0.1) !important;">Global Sentiments</h4>
                    
                    <div class="metric-box border-0 pb-4">
                        <div class="metric-value text-warning"><i class="bi bi-star-fill me-2"></i>{{ $rating }}</div>
                        <div class="metric-label mt-2">Critical Rating</div>
                    </div>
                    
                    <div class="row g-0 border-top border-bottom" style="border-color: rgba(255,255,255,0.1) !important;">
                        <div class="col-6 metric-box">
                            <div class="metric-value fs-4 text-success">{{ $likes }}</div>
                            <div class="metric-label mt-2">Active Players</div>
                        </div>
                        <div class="col-6 metric-box border-0">
                            <div class="metric-value fs-4 text-info">{{ $reviewsDisplay }}</div>
                            <div class="metric-label mt-2">Total Reviews</div>
                        </div>
                    </div>

                    <div class="mt-4 pt-3 text-center">
                        <h6 class="text-secondary text-uppercase tracking-widest mb-3">System Requirements</h6>
                        <ul class="list-unstyled text-start small opacity-75 lh-lg px-3">
                            <li><i class="bi bi-cpu text-info me-2"></i> Intel Core i5 / AMD Ryzen 5</li>
                            <li><i class="bi bi-gpu-card text-info me-2"></i> RTX 3060 / RX 6600</li>
                            <li><i class="bi bi-memory text-info me-2"></i> 16 GB DDR4 RAM</li>
                            <li><i class="bi bi-windows text-info me-2"></i> Windows 10/11 64-bit</li>
                        </ul>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Scripts -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://unpkg.com/aos@2.3.1/dist/aos.js"></script>
    <script>
        AOS.init({ duration: 800, once: true, offset: 50 });

        // Real Rating Logic
        const starItems = document.querySelectorAll('.star-item');
        const ratingInput = document.getElementById('ratingInput');

        starItems.forEach((star, index) => {
            star.addEventListener('click', () => {
                const val = star.getAttribute('data-value');
                ratingInput.value = val;
                
                starItems.forEach((s, i) => {
                    if (i <= index) {
                        s.style.color = '#ffd700';
                        s.classList.replace('bi-star', 'bi-star-fill');
                    } else {
                        s.style.color = 'var(--card-border)';
                        s.classList.replace('bi-star-fill', 'bi-star');
                    }
                });
            });
        });
    </script>
</body>
</html>
