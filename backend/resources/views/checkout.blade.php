<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Checkout | CORE GAMING HUB</title>
    
    <link href="https://fonts.googleapis.com/css2?family=Orbitron:wght@400;900&family=Poppins:wght@300;500;700&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
    <link href="{{ asset('assets/css/background.css') }}" rel="stylesheet">
    
    <style>
        :root {
            --neon-cyan: #00f2ff;
            --neon-purple: #bc13fe;
            --bg-dark: #010812;
            --glass-bg: rgba(255, 255, 255, 0.05);
            --card-border: rgba(0, 242, 255, 0.2);
        }
        body { 
            background: #010812;
            color: #e0e6ed; 
            font-family: 'Poppins', sans-serif; 
        }
        
        /* Navbar */
        .navbar { background: rgba(2, 12, 27, 0.95); border-bottom: 1px solid var(--neon-cyan); padding: 10px 0; }
        .navbar-brand span { font-family: 'Orbitron', sans-serif; font-weight: 900; background: linear-gradient(to right, var(--neon-cyan), var(--neon-purple)); background-clip: text; -webkit-background-clip: text; -webkit-text-fill-color: transparent; }
        
        .checkout-box {
            background: var(--glass-bg);
            backdrop-filter: blur(20px);
            border: 1px solid var(--card-border);
            border-radius: 20px;
            padding: 40px;
            box-shadow: 0 15px 40px rgba(0,0,0,0.6), inset 0 0 30px rgba(0, 242, 255, 0.05);
            margin-top: 50px;
        }

        .server-option {
            background: rgba(0,0,0,0.4);
            border: 2px solid rgba(255,255,255,0.1);
            border-radius: 12px;
            padding: 20px;
            cursor: pointer;
            transition: 0.3s;
            display: flex;
            align-items: center;
        }
        
        .server-option:hover {
            border-color: var(--neon-cyan);
            background: rgba(0, 242, 255, 0.05);
        }

        .server-option.selected {
            border-color: var(--neon-cyan);
            background: rgba(0, 242, 255, 0.1);
            box-shadow: 0 0 20px rgba(0, 242, 255, 0.2);
        }
        
        .server-option input[type="radio"] {
            display: none;
        }

        .server-icon {
            font-size: 2rem;
            margin-right: 20px;
            color: var(--neon-cyan);
        }

        .btn-confirm {
            background: linear-gradient(45deg, #00f2ff, #bc13fe);
            color: #fff;
            font-family: 'Orbitron', sans-serif;
            font-weight: 900;
            letter-spacing: 2px;
            border: none;
            padding: 15px 30px;
            border-radius: 10px;
            width: 100%;
            text-transform: uppercase;
            box-shadow: 0 0 20px rgba(0, 242, 255, 0.4);
            transition: 0.3s;
            font-size: 1.2rem;
            margin-top: 30px;
        }
        
        .btn-confirm:hover {
            transform: scale(1.02);
            box-shadow: 0 0 40px rgba(188, 19, 254, 0.6);
            color: white;
        }

        .price-tag {
            font-family: 'Orbitron', sans-serif;
            font-size: 2.5rem;
            font-weight: 900;
            color: #00f2ff;
            text-shadow: 0 0 15px rgba(0, 242, 255, 0.5);
        }
        
        .game-banner {
            width: 100%;
            height: 200px;
            object-fit: cover;
            border-radius: 12px;
            border: 1px solid var(--neon-purple);
            margin-bottom: 20px;
        }
    </style>
</head>
<body>

    <nav class="navbar">
        <div class="container d-flex justify-content-between align-items-center">
            <div style="width: 90px;"></div>
            <a class="navbar-brand d-flex align-items-center m-0" href="#">
                <img src="{{ asset('assets/images/logo.png') }}" alt="Logo" height="35" class="me-2"> 
                <span>SECURE CHECKOUT TERMINAL</span>
            </a>
            <a href="{{ url('/') }}" class="btn btn-outline-info rounded-pill border-2" style="font-family: 'Orbitron', sans-serif; font-weight: 700;">
                BACK <i class="bi bi-arrow-right ms-1"></i>
            </a>
        </div>
    </nav>

    <div class="container pb-5">
        <div class="row justify-content-center">
            <div class="col-lg-8">
                
                <div class="checkout-box" style="margin-top: 10px;">
                    <div class="text-center mb-4">
                        <i class="bi bi-shield-lock-fill text-success fs-1 mb-2"></i>
                        <h2 style="font-family: 'Orbitron', sans-serif;">AUTHORIZE SECURE DOWNLOAD</h2>
                        <p class="text-secondary">Please confirm your download server preference below.</p>
                    </div>

                    <div class="row">
                        <!-- Game Details -->
                        <div class="col-md-5 border-end border-secondary border-opacity-25 pb-4 pb-md-0 pe-md-4 text-center">
                            @php $imgSrc = str_starts_with($game->image_path, 'http') ? $game->image_path : asset($game->image_path); @endphp
                            <img src="{{ $imgSrc }}" class="game-banner shadow" alt="{{ $game->title }}">
                            <h4 class="fw-bold text-white">{{ $game->title }}</h4>
                            <div class="badge bg-danger mb-2">{{ $game->category }}</div>
                            <p class="small text-secondary mb-0">Authorized size: {{ $game->file_size_mb ? number_format((float)$game->file_size_mb, 2) . ' MB' : 'Varies' }}</p>
                            
                            <hr class="border-secondary opacity-25 my-4">
                            
                            <h6 class="text-uppercase tracking-widest text-secondary small">Total Payment</h6>
                            <div class="price-tag">{{ $game->is_free ? 'FREE' : '$' . number_format($game->price, 2) }}</div>
                        </div>

                        <!-- Checkout Form -->
                        <div class="col-md-7 ps-md-4 pt-4 pt-md-0">
                            <form action="{{ route('purchase.submit') }}" method="POST">
                                @csrf
                                <input type="hidden" name="game_id" value="{{ $game->id }}">
                                
                                <h5 class="text-info mb-3 border-bottom border-info border-opacity-25 pb-2"><i class="bi bi-person-badge"></i> User Identification</h5>
                                <div class="mb-2">
                                    <span class="text-secondary small">Authenticated User:</span>
                                    <div class="fw-bold text-white">{{ auth()->user()->name }}</div>
                                </div>
                                <div class="mb-4">
                                    <span class="text-secondary small">Email Comm Link:</span>
                                    <div class="fw-bold text-white">{{ auth()->user()->email }}</div>
                                </div>

                                <h5 class="text-info mb-3 border-bottom border-info border-opacity-25 pb-2 mt-4"><i class="bi bi-hdd-network"></i> Select Download Server</h5>
                                
                                <!-- Core Direct Server Option -->
                                <label class="server-option mb-3 w-100" id="option-core">
                                    <input type="radio" name="server_choice" value="Core Direct Server">
                                    <div class="server-icon"><i class="bi bi-lightning-charge-fill text-warning"></i></div>
                                    <div>
                                        <h5 class="mb-1 fw-bold text-white">Core Direct Server</h5>
                                        <p class="mb-0 small text-secondary">Ultra-fast local hub server. Recommended for max speed.</p>
                                    </div>
                                </label>

                                <!-- Official Vendor Server Option -->
                                <label class="server-option w-100" id="option-official">
                                    <input type="radio" name="server_choice" value="Official Vendor">
                                    <div class="server-icon"><i class="bi bi-globe2 text-info"></i></div>
                                    <div>
                                        <h5 class="mb-1 fw-bold text-white">Official Network</h5>
                                        <p class="mb-0 small text-secondary">Direct connection to the original publisher's website.</p>
                                    </div>
                                </label>

                                <button type="submit" class="btn-confirm" id="confirmBtn" disabled style="opacity: 0.5; cursor: not-allowed;">
                                    <i class="bi bi-cloud-arrow-down-fill me-2"></i> Confirm & Initialize
                                </button>
                            </form>
                        </div>
                    </div>
                </div>

            </div>
        </div>
    </div>

    <script>
        // Radio button selection UI logic
        const coreOption = document.getElementById('option-core');
        const officialOption = document.getElementById('option-official');
        const radios = document.querySelectorAll('input[name="server_choice"]');
        const confirmBtn = document.getElementById('confirmBtn');

        radios.forEach(radio => {
            radio.addEventListener('change', function() {
                // Enable button
                confirmBtn.disabled = false;
                confirmBtn.style.opacity = '1';
                confirmBtn.style.cursor = 'pointer';

                if (this.value === 'Core Direct Server') {
                    coreOption.classList.add('selected');
                    officialOption.classList.remove('selected');
                } else {
                    officialOption.classList.add('selected');
                    coreOption.classList.remove('selected');
                }
            });
        });
    </script>
</body>
</html>
