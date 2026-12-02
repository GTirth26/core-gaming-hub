<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Profile | CORE GAMING HUB</title>
    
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
            --glass-bg: rgba(255, 255, 255, 0.05);
            --card-border: rgba(0, 242, 255, 0.2);
        }
        body { 
            background: #010812;
            color: #e0e6ed; 
            font-family: 'Poppins', sans-serif; 
        }
        
        .navbar { background: rgba(2, 12, 27, 0.95); border-bottom: 1px solid var(--neon-cyan); padding: 10px 0; }
        .navbar-brand span { font-family: 'Orbitron', sans-serif; font-weight: 900; background: linear-gradient(to right, var(--neon-cyan), var(--neon-purple)); background-clip: text; -webkit-background-clip: text; -webkit-text-fill-color: transparent; }
        
        .profile-container {
            background: rgba(255, 255, 255, 0.05);
            backdrop-filter: blur(25px);
            border: 1px solid rgba(255, 255, 255, 0.1);
            padding: 40px;
            border-radius: 35px;
            width: 100%;
            max-width: 600px;
            margin: 50px auto;
            position: relative;
            box-shadow: 0 40px 100px rgba(0, 0, 0, 0.8), inset 0 0 20px rgba(255, 255, 255, 0.05);
        }

        .profile-container::before {
            content: "";
            position: absolute;
            top: -2px; left: -2px; right: -2px; bottom: -2px;
            background: linear-gradient(45deg, var(--neon-cyan), transparent, var(--neon-purple));
            z-index: -1;
            border-radius: 35px;
            opacity: 0.3;
        }

        .form-label {
            color: rgba(255, 255, 255, 0.7);
            font-size: 0.85rem;
            text-transform: uppercase;
            letter-spacing: 1px;
            margin-bottom: 5px;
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
            border-color: var(--neon-purple);
            box-shadow: 0 0 15px rgba(188, 19, 254, 0.3);
            color: white;
        }

        .btn-update {
            background: linear-gradient(45deg, var(--neon-cyan), var(--neon-purple));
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

        .btn-update:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(188, 19, 254, 0.6);
            color: white;
        }

        .profile-avatar {
            width: 80px;
            height: 80px;
            border-radius: 50%;
            background: rgba(0, 242, 255, 0.2);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 2.5rem;
            color: var(--neon-cyan);
            margin: 0 auto 20px auto;
            border: 2px solid var(--neon-cyan);
            box-shadow: 0 0 15px rgba(0, 242, 255, 0.4);
        }
    </style>
</head>
<body>

    <nav class="navbar">
        <div class="container d-flex justify-content-between align-items-center">
            <a href="{{ url('/') }}" class="btn btn-outline-info rounded-pill border-2" style="font-family: 'Orbitron', sans-serif; font-weight: 700;">
                <i class="bi bi-arrow-left me-1"></i> BACK
            </a>
            <a class="navbar-brand d-flex align-items-center m-0" href="{{ url('/') }}">
                <img src="{{ asset('assets/images/logo.png') }}" alt="Logo" height="35" class="me-2"> 
                <span>PROFILE SETTINGS</span>
            </a>
            <div style="width: 90px;"></div>
        </div>
    </nav>

    <div class="container pb-5">
        <div class="profile-container" data-aos="zoom-in">
            <div class="profile-avatar">
                <i class="bi bi-person-fill"></i>
            </div>
            <h3 class="text-center mb-4" style="font-family: 'Orbitron', sans-serif; color: var(--neon-cyan);">Account Portal</h3>

            @if(session('success'))
                <div class="alert alert-success bg-transparent border-success text-success text-center py-2" style="border-radius: 10px;">
                    <i class="bi bi-check-circle me-2"></i>{{ session('success') }}
                </div>
            @endif

            <form action="{{ route('profile.update') }}" method="POST">
                @csrf
                <div class="row">
                    <div class="col-md-12 mb-3">
                        <label class="form-label">Full Name / Gamer Tag</label>
                        <input type="text" name="name" class="form-control" value="{{ auth()->user()->name }}" required>
                    </div>

                    <div class="col-md-12 mb-3">
                        <label class="form-label">Email Address</label>
                        <input type="email" name="email" class="form-control" value="{{ auth()->user()->email }}" required>
                    </div>

                    <div class="col-md-12 mb-3">
                        <label class="form-label">Mobile / Contact Number</label>
                        <input type="text" name="contact" class="form-control" value="{{ auth()->user()->contact === 'N/A' ? '' : auth()->user()->contact }}" placeholder="e.g. +1 555 0192">
                    </div>

                    <div class="col-md-12 mb-4">
                        <label class="form-label">New Password <span class="text-secondary" style="font-size: 0.75rem; text-transform:none;">(Leave blank to keep current)</span></label>
                        <input type="password" name="password" class="form-control" placeholder="••••••••">
                    </div>
                </div>

                <button type="submit" class="btn-update">Update Profile Settings</button>
            </form>
        </div>
    </div>

    <script src="https://unpkg.com/aos@2.3.1/dist/aos.js"></script>
    <script>AOS.init({ once: true });</script>
</body>
</html>
