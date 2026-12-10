<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Employee Feedback System</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link rel="icon" href="Images/fulllogoefs2.png" type="image/png">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>

    <!-- Header -->
    <nav class="navbar navbar-expand-lg navbar-light bg-light px-4 py-2 shadow-sm">
        <a class="navbar-brand d-flex align-items-center" href="#">
            <img src="Images/fulllogoefs2.png" alt="EFS Logo" style="width: 60px; height: 50px;" class="me-2">
            <strong>Employee Feedback System</strong>
        </a>
        <div class="ms-auto">
            <a href="login.html" class="btn btn-outline-primary me-2">Login</a>
            <a href="contact.html" class="btn btn-outline-secondary">Contact</a>
        </div>
    </nav>

    <!-- Summary -->
    <div class="container text-center my-4">
        <h2 class="fw-bold">Welcome to Employee Feedback System</h2>
        <p class="lead">Collect feedback, evaluate performance, and improve employee engagement in your organization.</p>
    </div>

    <!-- Carousel -->
    <div id="efsCarousel" class="carousel slide container" data-bs-ride="carousel">
        <div class="carousel-inner rounded shadow-sm">
            <div class="carousel-item active">
                <img src="Images/slide1.jpg" class="d-block w-100" alt="Slide 1">
            </div>
            <div class="carousel-item">
                <img src="Images/slide2.jpg" class="d-block w-100" alt="Slide 2">
            </div>
            <div class="carousel-item">
                <img src="Images/slide3.jpg" class="d-block w-100" alt="Slide 3">
            </div>
            <div class="carousel-item">
                <img src="Images/slide4.jpg" class="d-block w-100" alt="Slide 4">
            </div>
        </div>
        <button class="carousel-control-prev" type="button" data-bs-target="#efsCarousel" data-bs-slide="prev">
            <span class="carousel-control-prev-icon"></span>
        </button>
        <button class="carousel-control-next" type="button" data-bs-target="#efsCarousel" data-bs-slide="next">
            <span class="carousel-control-next-icon"></span>
        </button>
    </div>

    <!-- How It Works + Video -->
    <div class="container mt-5 mb-4">
        <div class="row g-4">
            <div class="col-md-6">
                <h4 class="fw-bold">How It Works</h4>
                <ul class="list-group">
                    <li class="list-group-item">1. Admin adds employees and generates QR code.</li>
                    <li class="list-group-item">2. Customers scan QR and give feedback.</li>
                    <li class="list-group-item">3. Feedback is saved in system securely.</li>
                    <li class="list-group-item">4. Admin/Employee can view performance.</li>
                </ul>
            </div>
            <div class="col-md-6">
                <h4 class="fw-bold">Watch How It Works</h4>
                <div class="ratio ratio-16x9">
                    <iframe src="https://www.youtube.com/embed/VIDEO_ID" title="YouTube video" allowfullscreen></iframe>
                </div>
                <div class="text-center mt-2">
                    <a href="https://www.youtube.com" target="_blank" class="btn btn-danger">Watch on YouTube</a>
                </div>
            </div>
        </div>
    </div>

    <!-- Contact Us via Google Form -->
    <div class="container mb-5">
        <h4 class="fw-bold text-center mb-3">Contact Us</h4>
        <div class="ratio ratio-4x3">
            <iframe src="https://docs.google.com/forms/d/e/1FAIpQLSdjhKZm5uFaXPQU77aVZcqOmcVSDY_bsN02VRuBWKwsEaFpTw/viewform?embedded=true" width="6 frameborder="0" marginheight="0" marginwidth="0">Loading…</iframe>
        </div>
    </div>

    <!-- Footer -->
    <footer class="bg-light text-center py-3 border-top">
        <div class="container">
            <p class="mb-0 text-muted">© 2025 Employee Feedback System. All rights reserved.</p>
        </div>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
