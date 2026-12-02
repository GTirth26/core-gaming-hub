<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sign Up | CORE GAMING HUB</title>
    
    <link href="https://fonts.googleapis.com/css2?family=Orbitron:wght@400;900&family=Poppins:wght@300;500&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
    <link href="https://unpkg.com/aos@2.3.1/dist/aos.css" rel="stylesheet">
    <link href="{{ asset('assets/css/background.css') }}" rel="stylesheet">
    
    <style>
        :root {
            --neon-cyan: #00f2ff;
            --neon-purple: #bc13fe;
            --bg-dark: #020c1b;
        }

        body {
            background-color: #010812;
            color: white;
            font-family: 'Poppins', sans-serif;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            overflow-x: hidden;
            padding: 40px 0;
        }

        .login-container {
            background: rgba(255, 255, 255, 0.05);
            backdrop-filter: blur(25px);
            border: 1px solid rgba(255, 255, 255, 0.1);
            padding: 50px;
            border-radius: 35px;
            width: 100%;
            max-width: 550px;
            box-shadow: 0 40px 100px rgba(0, 0, 0, 0.8), inset 0 0 20px rgba(255, 255, 255, 0.05);
            position: relative;
            transform-style: preserve-3d;
            perspective: 1500px;
            transition: transform 0.1s ease-out;
        }

        .login-container::before {
            content: "";
            position: absolute;
            top: -2px; left: -2px; right: -2px; bottom: -2px;
            background: linear-gradient(45deg, var(--neon-cyan), transparent, var(--neon-purple));
            z-index: -1;
            border-radius: 27px;
            opacity: 0.3;
        }

        .logo-area {
            text-align: center;
            margin-bottom: 30px;
        }

        .logo-area img {
            height: 60px;
            filter: drop-shadow(0 0 10px var(--neon-cyan));
            margin-bottom: 10px;
        }

        .logo-area h2 {
            font-family: 'Orbitron', sans-serif;
            font-weight: 900;
            font-size: 1.5rem;
            letter-spacing: 2px;
            color: var(--neon-purple);
            text-shadow: 0 0 10px rgba(188, 19, 254, 0.5);
        }

        .form-label {
            color: rgba(255, 255, 255, 0.7);
            font-size: 0.85rem;
            text-transform: uppercase;
            letter-spacing: 1px;
            margin-bottom: 5px;
        }

        .form-control, .form-select {
            background: rgba(255, 255, 255, 0.05);
            border: 1px solid rgba(0, 242, 255, 0.2);
            color: white;
            border-radius: 12px;
            padding: 10px 15px;
            transition: 0.3s;
        }

        .form-select option {
            background: var(--bg-dark);
            color: white;
        }

        .form-control:focus, .form-select:focus {
            background: rgba(255, 255, 255, 0.1);
            border-color: var(--neon-purple);
            box-shadow: 0 0 15px rgba(188, 19, 254, 0.3);
            color: white;
        }

        .btn-login {
            background: linear-gradient(45deg, var(--neon-purple), var(--neon-cyan));
            border: none;
            color: white;
            font-family: 'Orbitron', sans-serif;
            font-weight: 700;
            padding: 12px;
            border-radius: 12px;
            width: 100%;
            margin-top: 15px;
            transition: 0.4s;
            text-transform: uppercase;
        }

        .btn-login:hover {
            transform: scale(1.02);
            box-shadow: 0 0 25px rgba(188, 19, 254, 0.6);
            color: white;
        }

        .back-link, .login-link {
            display: block;
            text-align: center;
            margin-top: 15px;
            color: rgba(255, 255, 255, 0.5);
            text-decoration: none;
            font-size: 0.85rem;
            transition: 0.3s;
        }

        .login-link {
            font-weight: 500;
            color: var(--neon-purple);
            margin-top: 20px;
            font-size: 0.95rem;
        }

        .back-link:hover, .login-link:hover {
            color: var(--neon-cyan);
            text-shadow: 0 0 10px var(--neon-cyan);
        }

        .password-wrapper { position: relative; }
        .toggle-password {
            position: absolute; right: 15px; top: 50%; transform: translateY(-50%);
            cursor: pointer; color: rgba(255,255,255,0.5); font-size: 1.1rem;
            transition: 0.3s;
        }
        .toggle-password:hover { color: var(--neon-purple); }
    </style>
</head>
<body>

    <div class="bg-system">
        <div class="mesh-gradient"></div>
        <div class="hex-grid"></div>
        <div class="light-streak" style="left: 15%; animation-delay: 1s; height: 250px;"></div>
        <div class="light-streak" style="left: 80%; animation-delay: 4s; height: 350px;"></div>
    </div>

    <div class="login-container" data-aos="zoom-in" data-aos-duration="1000">
        <div class="logo-area" data-aos="fade-down" data-aos-delay="200">
            <img src="{{ asset('assets/images/logo.png') }}" onerror="this.src='https://via.placeholder.com/80/020c1b/bc13fe?text=CG'" alt="CG">
            <h2>NEW RECRUIT REGISTRATION</h2>
        </div>

        <form id="registerForm" action="{{ route('signup.submit') }}" method="POST"> 
            @csrf
            <div class="row">
                <div class="col-md-12 mb-3" data-aos="fade-up" data-aos-delay="300">
                    <label class="form-label">Mail ID <span class="text-danger">*</span></label>
                    <input type="email" name="email" class="form-control" placeholder="player@coregaming.com" value="{{ auth()->check() ? auth()->user()->email : '' }}" {{ auth()->check() ? 'readonly' : 'required' }}>
                </div>

                <div class="col-md-12 mb-4" data-aos="fade-up" data-aos-delay="400">
                    <label class="form-label">Secure Password <span class="text-danger">*</span></label>
                    <div class="password-wrapper">
                        <input type="password" name="password" id="password" class="form-control" placeholder="••••••••" required>
                        <span class="toggle-password" onclick="togglePass('password')"><i class="bi bi-eye"></i></span>
                    </div>
                </div>

                @if ($errors->any())
                    <div class="col-md-12 mb-3">
                        <div class="alert alert-danger py-2 small border-0" style="background: rgba(255, 71, 87, 0.1); color: #ff4757;">
                            <ul class="mb-0 ps-3">
                                @foreach ($errors->all() as $error)
                                    <li>{{ $error }}</li>
                                @endforeach
                            </ul>
                        </div>
                    </div>
                @endif
            </div>

            <div data-aos="fade-up" data-aos-delay="500">
                <button type="submit" class="btn-login shadow">Create Account</button>
            </div>

            <div data-aos="fade-up" data-aos-delay="1000" class="text-center mt-3">
                <a href="{{ url('/login') }}" class="login-link mt-2">Already registered? Go to Login</a>
            </div>

            <a href="{{ url('/') }}" class="back-link" data-aos="fade-in" data-aos-delay="1100">← Return to Main Hub</a>
        </form>
    </div>

    <!-- AOS JS -->
    <script src="https://unpkg.com/aos@2.3.1/dist/aos.js"></script>
    <script>
        AOS.init({ once: true });

        // 3D Tilt Logic for Login Container
        const card = document.querySelector('.login-container');
        document.addEventListener('mousemove', (e) => {
            const rect = card.getBoundingClientRect();
            const x = e.clientX - rect.left;
            const y = e.clientY - rect.top;
            
            const centerX = rect.width / 2;
            const centerY = rect.height / 2;
            
            const rotateX = (centerY - y) / 20;
            const rotateY = (x - centerX) / 20;
            
            card.style.transform = `perspective(1500px) rotateX(${rotateX}deg) rotateY(${rotateY}deg)`;
        });

        document.addEventListener('mouseleave', () => {
            card.style.transform = `perspective(1500px) rotateX(0deg) rotateY(0deg)`;
        });

        function togglePass(id) {
            const input = document.getElementById(id);
            const icon = event.currentTarget.querySelector('i');
            if (input.type === 'password') {
                input.type = 'text';
                icon.classList.replace('bi-eye', 'bi-eye-slash');
            } else {
                input.type = 'password';
                icon.classList.replace('bi-eye-slash', 'bi-eye');
            }
        }
    </script>
</body>
</html>
