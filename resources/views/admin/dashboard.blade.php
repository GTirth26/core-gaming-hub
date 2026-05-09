<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard | CORE GAMING HUB</title>
    
    <link href="https://fonts.googleapis.com/css2?family=Orbitron:wght@400;900&family=Poppins:wght@300;500;700&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
    <link href="https://unpkg.com/aos@2.3.1/dist/aos.css" rel="stylesheet">
    
    <style>
        :root {
            --neon-cyan: #00f2ff;
            --neon-purple: #bc13fe;
            --bg-dark: #020c1b;
            --glass-bg: rgba(255, 255, 255, 0.03);
        }
        body { 
            background: radial-gradient(circle at top left, #0a192f, #020c1b);
            color: #e0e6ed; 
            font-family: 'Poppins', sans-serif; 
            min-height: 100vh;
        }
        .navbar { background: rgba(2, 12, 27, 0.9); backdrop-filter: blur(20px); border-bottom: 1px solid var(--neon-cyan); }
        .dashboard-header { padding: 40px 0; text-align: center; }
        .dashboard-header h1 { font-family: 'Orbitron', sans-serif; font-weight: 900; letter-spacing: 4px; color: var(--neon-cyan); text-shadow: 0 0 15px rgba(0,242,255,0.4); }
        
        .admin-card {
            background: var(--glass-bg);
            border: 1px solid rgba(0, 242, 255, 0.1);
            border-radius: 20px;
            padding: 0;
            overflow: hidden;
            backdrop-filter: blur(10px);
            height: 100%;
        }
        .card-header-gaming {
            background: rgba(0, 242, 255, 0.1);
            padding: 15px 20px;
            font-family: 'Orbitron', sans-serif;
            font-weight: 700;
            color: var(--neon-cyan);
            border-bottom: 1px solid rgba(0, 242, 255, 0.2);
            text-transform: uppercase;
            font-size: 0.9rem;
        }
        .header-purchase {
            background: rgba(188, 19, 254, 0.1);
            color: var(--neon-purple);
            border-bottom: 1px solid rgba(188, 19, 254, 0.2);
        }
        .table { color: #fff; margin-bottom: 0; }
        .table thead th { border-bottom: 2px solid rgba(255,255,255,0.1); color: rgba(255,255,255,0.6); font-size: 0.75rem; text-transform: uppercase; padding: 15px 20px; }
        .table td { border-bottom: 1px solid rgba(255,255,255,0.05); font-size: 0.85rem; padding: 12px 20px; vertical-align: middle; }
        
        .btn-export {
            background: linear-gradient(45deg, #2ecc71, #27ae60);
            border: none;
            color: white;
            font-weight: 600;
            transition: 0.3s;
        }
        .btn-export:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(46, 204, 113, 0.4);
            color: white;
        }

        .search-box {
            position: relative;
            width: 300px;
        }
        .search-box input {
            background: rgba(255, 255, 255, 0.05);
            border: 1px solid rgba(0, 242, 255, 0.2);
            color: white;
            padding-left: 35px;
            border-radius: 50px;
        }
        .search-box input:focus {
            background: rgba(255, 255, 255, 0.1);
            border-color: var(--neon-cyan);
            box-shadow: 0 0 10px rgba(0, 242, 255, 0.2);
            color: white;
        }
        .search-box i {
            position: absolute;
            left: 12px;
            top: 50%;
            transform: translateY(-50%);
            color: var(--neon-cyan);
            font-size: 0.9rem;
        }
    </style>
</head>
<body>

    <nav class="navbar">
        <div class="container">
            <a class="navbar-brand d-flex align-items-center" href="{{ url('/') }}" style="text-decoration: none;">
                <span style="font-family: 'Orbitron', sans-serif; font-weight: 900; color: var(--neon-cyan);">CORE <span style="color: var(--neon-purple);">ADMIN</span></span>
            </a>
            <div class="ms-auto text-info small fw-bold">
                <i class="bi bi-shield-lock-fill"></i> Command Center v1.2
            </div>
        </div>
    </nav>

    <div class="container mt-4 mb-5">
        <div class="dashboard-header" data-aos="fade-down">
            <h1>SYSTEM ANALYTICS</h1>
            <p class="text-secondary">Comprehensive Login/Logout tracking and transaction monitoring</p>
        </div>

        <div class="row g-4">
            <div class="col-12 mb-4 d-flex flex-wrap justify-content-between align-items-center gap-3">
                <div class="d-flex align-items-center">
                    <h2 class="h4 text-info mb-0 lh-1 me-4">
                        <i class="bi bi-shield-lock me-2"></i>Admin Command Center
                    </h2>
                    <div class="search-box">
                        <i class="bi bi-search"></i>
                        <input type="text" id="dashboardSearch" class="form-control form-control-sm" placeholder="Search logs or sales..." onkeyup="filterData()">
                    </div>
                </div>
                <button onclick="exportToCSV()" class="btn btn-export btn-sm px-4 rounded-pill shadow">
                    <i class="bi bi-file-earmark-spreadsheet me-2"></i>Download Full Report (CSV)
                </button>
            </div>

            <!-- Quick Purchase Summary -->
            <div class="col-12">
                <div class="admin-card" data-aos="fade-left">
                    <div class="card-header-gaming header-purchase">
                        <i class="bi bi-cash-stack me-2"></i>Sales Report
                    </div>
                    <div class="table-responsive" style="max-height: 400px; overflow-y: auto;">
                        <table class="table table-dark table-hover" id="purchaseTable">
                            <thead>
                                <tr>
                                    <th>Customer</th>
                                    <th>Game</th>
                                    <th>Price</th>
                                    <th>Choice</th>
                                </tr>
                            </thead>
                            <tbody>
                                @forelse($purchases as $purchase)
                                <tr class="searchable-row">
                                    <td class="small fw-bold">{{ $purchase->customer_name }}</td>
                                    <td class="small text-info">{{ $purchase->game_title }}</td>
                                    <td class="small text-warning fw-bold">${{ $purchase->price }}</td>
                                    <td class="small">
                                        <span class="badge {{ str_contains($purchase->redirect_choice, 'Core') ? 'bg-warning text-dark' : 'bg-primary' }} x-small">
                                            {{ $purchase->redirect_choice ?: 'Unknown' }}
                                        </span>
                                    </td>
                                </tr>
                                @empty
                                <tr><td colspan="4" class="text-center py-4 text-muted">No sales yet</td></tr>
                                @endforelse
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>

            <!-- Full Contact List -->
            <div class="col-12 mt-4">
                <div class="admin-card" data-aos="fade-up">
                    <div class="card-header-gaming" style="background: rgba(46, 204, 113, 0.1); color: #2ecc71; border-bottom: 1px solid rgba(46, 204, 113, 0.2);">
                        <i class="bi bi-people-fill me-2"></i>Registered Contacts Database
                    </div>
                    <div class="table-responsive">
                        <table class="table table-dark table-hover" id="contactsTable">
                            <thead>
                                <tr>
                                    <th>ID</th>
                                    <th>Full Name</th>
                                    <th>Email Address</th>
                                    <th>Phone / Contact</th>
                                    <th>Role</th>
                                    <th>Joined On</th>
                                </tr>
                            </thead>
                            <tbody>
                                @forelse($contacts ?? [] as $contact)
                                <tr class="searchable-row">
                                    <td class="small opacity-50">#{{ $loop->iteration }}</td>
                                    <td class="fw-bold text-white">{{ $contact->name }}</td>
                                    <td class="small text-info">{{ $contact->email }}</td>
                                    <td class="fw-bold" style="color: #2ecc71;">{{ $contact->contact ?? 'N/A' }}</td>
                                    <td><span class="badge {{ $contact->role == 'admin' ? 'bg-danger' : 'bg-secondary' }} x-small text-uppercase">{{ $contact->role }}</span></td>
                                    <td class="small text-secondary">{{ $contact->created_at ? $contact->created_at->format('d M Y') : 'Unknown' }}</td>
                                </tr>
                                @empty
                                <tr><td colspan="6" class="text-center py-4 text-muted">No registered contacts</td></tr>
                                @endforelse
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Scripts -->
    <script src="https://unpkg.com/aos@2.3.1/dist/aos.js"></script>
    <script>
        AOS.init({ once: true });

        function filterData() {
            let input = document.getElementById("dashboardSearch").value.toLowerCase();
            document.querySelectorAll(".searchable-row").forEach(row => {
                let text = row.innerText.toLowerCase();
                row.style.display = text.includes(input) ? "" : "none";
            });
        }

        function exportToCSV() {
            let csv = [];
            
            // Header for Activity
            csv.push("USER ACTIVITY REPORT");
            csv.push("Name,Contact,Role,Action,Time");
            
            // Rows for Activity
            document.querySelectorAll("#activityTable tbody tr.searchable-row").forEach(tr => {
                if(tr.style.display === "none") return;
                let row = Array.from(tr.querySelectorAll("td")).map(td => `"${td.innerText.trim()}"`);
                csv.push(row.join(","));
            });

            csv.push("\nGAME SALES REPORT");
            csv.push("Customer,Game,Price");
            
            // Rows for Purchases
            document.querySelectorAll("#purchaseTable tbody tr.searchable-row").forEach(tr => {
                if(tr.style.display === "none") return;
                let row = Array.from(tr.querySelectorAll("td")).map(td => `"${td.innerText.trim()}"`);
                csv.push(row.join(","));
            });

            // Download
            let csvContent = "data:text/csv;charset=utf-8," + csv.join("\n");
            let encodedUri = encodeURI(csvContent);
            let link = document.createElement("a");
            link.setAttribute("href", encodedUri);
            link.setAttribute("download", "CoreGaming_Analytics_" + new Date().toISOString().slice(0,10) + ".csv");
            document.body.appendChild(link);
            link.click();
            document.body.removeChild(link);
        }
    </script>
</body>
</html>
