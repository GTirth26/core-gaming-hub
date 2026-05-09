<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login | CORE GAMING HUB</title>
    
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
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            overflow: hidden;
        }

        .login-container {
            background: rgba(255, 255, 255, 0.05);
            backdrop-filter: blur(25px);
            border: 1px solid rgba(255, 255, 255, 0.1);
            padding: 40px;
            border-radius: 35px;
            width: 100%;
            max-width: 650px;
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
            height: 80px;
            filter: drop-shadow(0 0 10px var(--neon-cyan));
            margin-bottom: 10px;
        }

        .logo-area h2 {
            font-family: 'Orbitron', sans-serif;
            font-weight: 900;
            font-size: 1.5rem;
            letter-spacing: 2px;
            color: var(--neon-cyan);
        }

        .form-label {
            color: rgba(255, 255, 255, 0.7);
            font-size: 0.9rem;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .form-control {
            background: rgba(255, 255, 255, 0.05);
            border: 1px solid rgba(0, 242, 255, 0.2);
            color: white;
            border-radius: 12px;
            padding: 12px 15px;
            transition: 0.3s;
        }

        .form-control:focus {
            background: rgba(255, 255, 255, 0.1);
            border-color: var(--neon-cyan);
            box-shadow: 0 0 15px rgba(0, 242, 255, 0.3);
            color: white;
        }

        .btn-login {
            background: linear-gradient(45deg, var(--neon-cyan), var(--neon-purple));
            border: none;
            color: white;
            font-family: 'Orbitron', sans-serif;
            font-weight: 700;
            padding: 12px;
            border-radius: 12px;
            width: 100%;
            margin-top: 10px;
            transition: 0.4s;
            text-transform: uppercase;
        }

        .btn-login:hover {
            transform: scale(1.02);
            box-shadow: 0 0 25px rgba(0, 242, 255, 0.6);
            color: white;
        }

        .back-link, .signup-link {
            display: block;
            text-align: center;
            margin-top: 15px;
            color: rgba(255, 255, 255, 0.5);
            text-decoration: none;
            font-size: 0.85rem;
            transition: 0.3s;
        }

        .signup-link {
            font-weight: 500;
            color: var(--neon-cyan);
            margin-top: 20px;
            font-size: 0.95rem;
        }

        .back-link:hover, .signup-link:hover {
            color: var(--neon-purple);
            text-shadow: 0 0 10px var(--neon-purple);
        }

        .password-wrapper { position: relative; }
        .toggle-password {
            position: absolute; right: 15px; top: 50%; transform: translateY(-50%);
            cursor: pointer; color: rgba(255,255,255,0.5); font-size: 1.2rem;
            transition: 0.3s;
        }
        .toggle-password:hover { color: var(--neon-cyan); }

        /* Toggle Slider */
        .mode-toggle {
            display: flex;
            background: rgba(255, 255, 255, 0.05);
            border-radius: 50px;
            padding: 5px;
            margin-bottom: 30px;
            position: relative;
            border: 1px solid rgba(0, 242, 255, 0.2);
        }
        .mode-btn {
            flex: 1;
            padding: 8px;
            text-align: center;
            font-family: 'Orbitron', sans-serif;
            font-size: 0.8rem;
            font-weight: 700;
            color: rgba(255, 255, 255, 0.5);
            cursor: pointer;
            z-index: 1;
            transition: 0.3s;
        }
        .mode-btn.active {
            color: #000;
        }
        .slider-pill {
            position: absolute;
            top: 5px;
            left: 5px;
            width: calc(50% - 5px);
            height: calc(100% - 10px);
            background: linear-gradient(45deg, var(--neon-cyan), var(--neon-purple));
            border-radius: 50px;
            transition: 0.3s cubic-bezier(0.68, -0.55, 0.265, 1.55);
        }
    </style>
</head>
<body>

    <div class="bg-system">
        <div class="mesh-gradient"></div>
        <div class="hex-grid"></div>
        <div class="light-streak" style="left: 20%; animation-delay: 0s; height: 300px;"></div>
        <div class="light-streak" style="left: 70%; animation-delay: 3s; height: 200px;"></div>
    </div>

    <div class="login-container" data-aos="zoom-in" data-aos-duration="1000">
        <div class="logo-area" data-aos="fade-down" data-aos-delay="200">
            <img src="{{ asset('assets/images/logo.png') }}" onerror="this.src='https://via.placeholder.com/80/020c1b/00f2ff?text=CG'" alt="CG">
            <h2>LOGIN SECURE</h2>
        </div>

        <div class="mode-toggle" data-aos="fade-up" data-aos-delay="300">
            <div class="slider-pill" id="sliderPill"></div>
            <div class="mode-btn active" id="userBtn" onclick="setMode('user')">USER</div>
            <div class="mode-btn" id="adminBtn" onclick="setMode('admin')">ADMIN</div>
        </div>

        <form id="loginForm" action="{{ route('login.submit') }}" method="POST"> 
            @csrf
            <input type="hidden" name="role" id="roleInput" value="user">
            
            <div class="row">
                <div class="col-md-6 mb-3 extra-field" data-offset="true" data-aos="fade-right" data-aos-delay="400">
                    <label class="form-label">Full Name</label>
                    <input type="text" name="full_name" class="form-control" placeholder="John Doe">
                </div>

                <div class="col-md-6 mb-3 extra-field" data-offset="true" data-aos="fade-left" data-aos-delay="450">
                    <label class="form-label">Contact No.</label>
                    <input type="tel" name="contact" class="form-control" placeholder="+91 XXXXX XXXXX">
                </div>

                <div class="col-md-12 mb-3" data-aos="fade-right" data-aos-delay="500">
                    <label class="form-label">Mail ID</label>
                    <input type="email" name="email" class="form-control" placeholder="player@coregaming.com" required>
                </div>

                <div class="col-md-6 mb-3" data-aos="fade-left" data-aos-delay="550">
                    <label class="form-label">Password</label>
                    <div class="password-wrapper">
                        <input type="password" name="password" id="password" class="form-control" placeholder="••••••••" required>
                        <span class="toggle-password" onclick="togglePass('password')"><i class="bi bi-eye"></i></span>
                    </div>
                </div>

                <div class="col-md-6 mb-3 extra-field" data-aos="fade-right" data-aos-delay="600">
                    <label class="form-label">Confirm Password</label>
                    <div class="password-wrapper">
                        <input type="password" name="password_confirmation" id="password_confirmation" class="form-control" placeholder="••••••••">
                        <span class="toggle-password" onclick="togglePass('password_confirmation')"><i class="bi bi-eye"></i></span>
                    </div>
                </div>
            </div>
            
            @if ($errors->any())
                <div class="alert alert-danger py-2 small border-0 mt-2" style="background: rgba(255, 71, 87, 0.1); color: #ff4757;">
                    <ul class="mb-0 ps-3">
                        @foreach ($errors->all() as $error)
                            <li>{{ $error }}</li>
                        @endforeach
                    </ul>
                </div>
            @endif

            <div class="mt-4" data-aos="fade-up" data-aos-delay="600">
                <button type="submit" class="btn-login shadow" id="submitBtn">Enter Hub</button>
            </div>

            <div data-aos="fade-up" data-aos-delay="700">
                <a href="{{ url('/signup') }}" class="signup-link" id="signupLinkText">New to the Hub? Go to Sign Up Page</a>
            </div>

            <a href="{{ url('/') }}" class="back-link" data-aos="fade-in" data-aos-delay="800">← Return to Main Hub</a>
        </form>
    </div>

    <!-- AOS JS -->
    <script src="https://unpkg.com/aos@2.3.1/dist/aos.js"></script>
    <script>
        function setMode(mode) {
            const pill = document.getElementById('sliderPill');
            const userBtn = document.getElementById('userBtn');
            const adminBtn = document.getElementById('adminBtn');
            const roleInput = document.getElementById('roleInput');
            const signupLink = document.getElementById('signupLinkText');
            const submitBtn = document.getElementById('submitBtn');

            // Find extra fields to hide/show visually
            const extraFields = document.querySelectorAll('.extra-field');

            if (mode === 'admin') {
                pill.style.left = "calc(50%)";
                adminBtn.classList.add('active');
                userBtn.classList.remove('active');
                roleInput.value = 'admin';
                submitBtn.innerText = "Access Dashboard";
                signupLink.style.display = "none";
                
                extraFields.forEach(el => el.style.display = "block");
            } else {
                pill.style.left = "5px";
                userBtn.classList.add('active');
                adminBtn.classList.remove('active');
                roleInput.value = 'user';
                submitBtn.innerText = "Enter Hub";
                signupLink.style.display = "block";
                
                extraFields.forEach(el => el.style.display = "block");
            }
        }

        // Initialize default state
        setMode('user');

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

        AOS.init({ duration: 1000, once: true });

        // 3D Tilt Logic for Login Container
        const card = document.querySelector('.login-container');
        document.addEventListener('mousemove', (e) => {
            const rect = card.getBoundingClientRect();
            const x = e.clientX - rect.left;
            const y = e.clientY - rect.top;
            
            const centerX = rect.width / 2;
            const centerY = rect.height / 2;
            
            const rotateX = (centerY - y) / 15;
            const rotateY = (x - centerX) / 15;
            
            card.style.transform = `perspective(1500px) rotateX(${rotateX}deg) rotateY(${rotateY}deg)`;
        });

        document.addEventListener('mouseleave', () => {
            card.style.transform = `perspective(1500px) rotateX(0deg) rotateY(0deg)`;
        });
    </script>
</body>
</html>
