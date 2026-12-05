<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>AI Freelancing Platform</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: #eef5f5;
            text-align: center;
            margin: 0;
        }

        header {
            background: #123b45;
            color: white;
            padding: 30px;
        }

        .container {
            max-width: 900px;
            margin: 50px auto;
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 20px;
            padding: 20px;
        }

        .card {
            background: white;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 4px 12px #00000015;
        }

        a {
            display: block;
            background: #169ba5;
            color: white;
            padding: 12px;
            border-radius: 6px;
            text-decoration: none;
        }

        a:hover {
            background: #123b45;
        }

        footer {
            padding: 20px;
            color: #555;
        }
    </style>
    <link rel="stylesheet" href="/AIFreelance_Final/common.css">
</head>

<body>

<header>
    <h1>AI Freelancing Platform</h1>
    <p>Connecting Clients and AI Professionals</p>
</header>

<div class="container">

    <div class="card">
        <h2>Freelancer Management</h2>
        <a href="Freelancer/login.html">Freelancer Login</a>
    </div>

    <div class="card">
        <h2>Client Management</h2>
        <a href="Client/Client-login.html">Client Login</a>
    </div>

    <div class="card">
        <h2>Project Management</h2>
        <a href="Project/browse_projects.php">Browse Projects</a>
    </div>

    <div class="card">
        <h2>Proposal & Assignment</h2>
        <a href="Proposal/index.php">Manage Proposals</a>
    </div>

    <div class="card">
        <h2>Payment & Review</h2>
        <a href="PaymentReview/index.php">Payments and Reviews</a>
    </div>

    <div class="card">
        <h2>Admin & Reporting</h2>
        <a href="Admin/index.php">Admin Portal</a>
    </div>

</div>

<footer>
    AI Freelancing Platform | PUSL2019 Group Project
</footer>

</body>
</html>