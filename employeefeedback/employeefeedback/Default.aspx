<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="employeefeedback.Default" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <title>Employee Feedback System</title>
    <link rel="icon" type="image/png" href="Images/fulllogoefs2.png" />
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <meta http-equiv="Cache-Control" content="no-cache, no-store, must-revalidate" />
    <meta http-equiv="Pragma" content="no-cache" />
    <meta http-equiv="Expires" content="-1" />
    <meta name="robots" content="noarchive" />

    <link rel="preconnect" href="https://fonts.googleapis.com" />
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin="anonymous" />
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet" />
    <script src="https://code.jquery.com/jquery-3.6.4.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

    <style>
        :root {
            --efs-navy: #0f172a;
            --efs-navy-soft: #1e293b;
            --efs-purple: #6366f1;
            --efs-coral: #f97316;
            --efs-gradient: linear-gradient(135deg, #6366f1 0%, #a855f7 50%, #f97316 100%);
            --efs-surface: #f8fafc;
            --efs-border: #e2e8f0;
        }

        html {
            scroll-behavior: smooth;
        }

        body {
            font-family: 'Plus Jakarta Sans', -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
            background: radial-gradient(circle at top left, rgba(99, 102, 241, 0.08), transparent 40%),
                        radial-gradient(circle at top right, rgba(249, 115, 22, 0.08), transparent 40%),
                        var(--efs-surface);
            color: var(--efs-navy);
            margin: 0;
        }

        /* Glassmorphic Sticky Navbar */
        .efs-navbar {
            background: rgba(255, 255, 255, 0.9);
            backdrop-filter: blur(12px);
            -webkit-backdrop-filter: blur(12px);
            border-bottom: 1px solid var(--efs-border);
            position: sticky;
            top: 0;
            z-index: 1040;
        }

        .efs-brand-title {
            font-weight: 700;
            font-size: 1.05rem;
            color: var(--efs-navy);
            letter-spacing: -0.02em;
        }

        .efs-nav-link {
            font-weight: 600;
            font-size: 0.92rem;
            color: #334155 !important;
            transition: color 0.2s ease;
        }

        .efs-nav-link:hover {
            color: var(--efs-purple) !important;
        }

        .btn-efs-gradient {
            background: var(--efs-gradient);
            border: none;
            color: #ffffff !important;
            font-weight: 600;
            border-radius: 10px;
            padding: 0.55rem 1.3rem;
            box-shadow: 0 6px 18px rgba(99, 102, 241, 0.25);
            transition: transform 0.18s ease, box-shadow 0.18s ease, opacity 0.18s ease;
        }

        .btn-efs-gradient:hover {
            transform: translateY(-1px);
            box-shadow: 0 10px 24px rgba(99, 102, 241, 0.35);
            opacity: 0.96;
        }

        .efs-login-dropdown {
            min-width: 330px;
            z-index: 1050;
            border: 1px solid var(--efs-border);
            border-radius: 16px;
            box-shadow: 0 20px 45px rgba(15, 23, 42, 0.16) !important;
        }

        /* Hero Carousel — Uniform 3-Slide Height */
        .efs-hero-wrapper {
            padding: 1.25rem 0 0.75rem;
        }

        .efs-carousel-inner {
            border-radius: 18px;
            overflow: hidden;
            box-shadow: 0 18px 40px rgba(15, 23, 42, 0.14);
            border: 1px solid rgba(255, 255, 255, 0.12);
            background: var(--efs-navy);
        }

        .efs-slide-box {
            width: 100%;
            height: 380px;
            background: radial-gradient(circle at 15% 25%, rgba(99, 102, 241, 0.28), transparent 45%),
                        radial-gradient(circle at 85% 75%, rgba(249, 115, 22, 0.24), transparent 45%),
                        var(--efs-navy);
            color: #ffffff;
            display: flex;
            align-items: center;
            justify-content: center;
            position: relative;
        }

        .efs-banner-bg {
            position: absolute;
            inset: 0;
            width: 100%;
            height: 100%;
            object-fit: cover;
            object-position: center;
            filter: blur(28px) saturate(1.25) brightness(0.75);
            transform: scale(1.15);
            z-index: 0;
        }

        .efs-banner-img {
            position: relative;
            z-index: 1;
            width: auto;
            max-width: 100%;
            height: 100%;
            margin: 0 auto;
            object-fit: contain;
            object-position: center;
            display: block;
            -webkit-mask-image: linear-gradient(to right, transparent 0%, black 12%, black 88%, transparent 100%);
            mask-image: linear-gradient(to right, transparent 0%, black 12%, black 88%, transparent 100%);
        }

        .efs-slide-content {
            width: 100%;
            padding: 2rem 4.25rem;
        }

        .efs-slide-visual {
            background: rgba(255, 255, 255, 0.06);
            border: 1px solid rgba(255, 255, 255, 0.14);
            border-radius: 16px;
            padding: 1.25rem;
            box-shadow: 0 16px 36px rgba(0, 0, 0, 0.28);
            backdrop-filter: blur(8px);
        }

        .efs-mini-bar {
            width: 18px;
            border-radius: 6px 6px 2px 2px;
            background: var(--efs-gradient);
        }

        .efs-slide-title {
            font-size: 2rem;
            font-weight: 800;
            line-height: 1.2;
            margin-bottom: 0.65rem;
        }

        .efs-slide-subtitle {
            font-size: 0.98rem;
            color: #cbd5e1;
            max-width: 640px;
            margin-bottom: 1.25rem;
        }

        .efs-pill-badge {
            display: inline-flex;
            align-items: center;
            gap: 0.45rem;
            padding: 0.35rem 0.9rem;
            border-radius: 999px;
            background: rgba(255, 255, 255, 0.1);
            border: 1px solid rgba(255, 255, 255, 0.18);
            font-size: 0.8rem;
            font-weight: 600;
            color: #f1f5f9;
        }

        .efs-feature-chip {
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
            padding: 0.55rem 1rem;
            border-radius: 12px;
            background: rgba(255, 255, 255, 0.08);
            border: 1px solid rgba(255, 255, 255, 0.14);
            font-size: 0.88rem;
            font-weight: 600;
            color: #ffffff;
        }

        .efs-feature-chip i {
            color: #fb923c;
        }

        #efsCarousel .carousel-control-prev,
        #efsCarousel .carousel-control-next {
            width: 44px;
            height: 44px;
            top: 50%;
            transform: translateY(-50%);
            background: rgba(15, 23, 42, 0.65);
            border: 1px solid rgba(255, 255, 255, 0.2);
            border-radius: 50%;
            margin: 0 12px;
            opacity: 0.85;
            transition: opacity 0.2s ease, background 0.2s ease;
        }

        #efsCarousel .carousel-control-prev:hover,
        #efsCarousel .carousel-control-next:hover {
            opacity: 1;
            background: rgba(99, 102, 241, 0.85);
        }

        .efs-pill-badge {
            display: inline-flex;
            align-items: center;
            gap: 0.45rem;
            padding: 0.35rem 0.9rem;
            border-radius: 999px;
            background: rgba(255, 255, 255, 0.1);
            border: 1px solid rgba(255, 255, 255, 0.18);
            font-size: 0.8rem;
            font-weight: 600;
            color: #e2e8f0;
        }

        .efs-step-card {
            background: rgba(255, 255, 255, 0.08);
            border: 1px solid rgba(255, 255, 255, 0.14);
            border-radius: 16px;
            padding: 1.25rem;
            height: 100%;
            transition: transform 0.2s ease, background 0.2s ease;
        }

        .efs-step-card:hover {
            transform: translateY(-3px);
            background: rgba(255, 255, 255, 0.12);
        }

        .efs-step-icon {
            width: 44px;
            height: 44px;
            border-radius: 12px;
            background: var(--efs-gradient);
            display: inline-flex;
            align-items: center;
            justify-content: center;
            color: #fff;
            font-size: 1.1rem;
            margin-bottom: 0.8rem;
        }

        /* Content Cards */
        .efs-card {
            background: #ffffff;
            border: 1px solid var(--efs-border);
            border-radius: 20px;
            box-shadow: 0 10px 30px rgba(15, 23, 42, 0.05);
            padding: 2rem;
            height: 100%;
        }

        .efs-role-item {
            display: flex;
            align-items: flex-start;
            gap: 0.9rem;
            padding: 0.9rem 1rem;
            border-radius: 12px;
            background: #f8fafc;
            border: 1px solid #e2e8f0;
            margin-bottom: 0.75rem;
            transition: border-color 0.2s ease, transform 0.2s ease;
        }

        .efs-role-item:hover {
            border-color: rgba(99, 102, 241, 0.45);
            transform: translateX(2px);
        }

        .efs-role-badge {
            width: 38px;
            height: 38px;
            border-radius: 10px;
            background: rgba(99, 102, 241, 0.12);
            color: var(--efs-purple);
            display: inline-flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
        }

        .efs-video-frame {
            border-radius: 16px;
            overflow: hidden;
            box-shadow: 0 12px 28px rgba(15, 23, 42, 0.12);
            border: 1px solid var(--efs-border);
            background: var(--efs-navy);
            position: relative;
        }

        .efs-video-facade {
            position: absolute;
            inset: 0;
            width: 100%;
            height: 100%;
            cursor: pointer;
            background: radial-gradient(circle at 20% 20%, rgba(99, 102, 241, 0.35), transparent 50%),
                        radial-gradient(circle at 80% 80%, rgba(249, 115, 22, 0.3), transparent 50%),
                        var(--efs-navy);
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            color: #ffffff;
            text-align: center;
            padding: 1.5rem;
        }

        .efs-video-play-btn {
            width: 68px;
            height: 68px;
            border-radius: 50%;
            background: var(--efs-gradient);
            display: inline-flex;
            align-items: center;
            justify-content: center;
            font-size: 1.5rem;
            color: #ffffff;
            box-shadow: 0 12px 30px rgba(99, 102, 241, 0.45);
            transition: transform 0.2s ease, box-shadow 0.2s ease;
            margin-bottom: 0.9rem;
        }

        .efs-video-facade:hover .efs-video-play-btn {
            transform: scale(1.08);
            box-shadow: 0 16px 36px rgba(249, 115, 22, 0.45);
        }

        /* Split Contact Card */
        .efs-contact-wrapper {
            border-radius: 22px;
            overflow: hidden;
            box-shadow: 0 18px 42px rgba(15, 23, 42, 0.08);
            border: 1px solid var(--efs-border);
            background: #ffffff;
        }

        .efs-contact-info {
            background: radial-gradient(circle at top right, rgba(249, 115, 22, 0.25), transparent 50%),
                        var(--efs-navy);
            color: #ffffff;
            padding: 2.5rem;
            height: 100%;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }

        .efs-contact-form {
            padding: 2.5rem;
            background: #ffffff;
        }

        .form-control {
            border-radius: 10px;
            border: 1px solid #cbd5e1;
            padding: 0.65rem 0.9rem;
            font-size: 0.94rem;
        }

        .form-control:focus {
            border-color: var(--efs-purple);
            box-shadow: 0 0 0 0.2rem rgba(99, 102, 241, 0.18);
        }

        .textcomment {
            resize: none;
        }

        /* Footer */
        .efs-footer {
            background: var(--efs-navy);
            color: #94a3b8;
            border-top: 1px solid rgba(255, 255, 255, 0.08);
        }

        .efs-footer a {
            color: #cbd5e1;
            transition: color 0.2s ease;
        }

        .efs-footer a:hover {
            color: #ffffff;
        }

        @media (max-width: 991.98px) {
            .efs-slide-box {
                height: 290px;
            }
            .efs-slide-content {
                padding: 1.5rem 3.5rem;
            }
            .efs-slide-title {
                font-size: 1.5rem;
            }
        }

        @media (max-width: 767.98px) {
            .efs-hero-wrapper {
                padding: 0.75rem 0 0.5rem;
            }
            .efs-carousel-inner {
                border-radius: 14px;
            }
            .efs-slide-box {
                height: 260px;
            }
            .efs-slide-content {
                padding: 1rem 1.15rem 3.25rem;
            }
            .efs-pill-badge {
                font-size: 0.7rem;
                padding: 0.25rem 0.65rem;
                margin-bottom: 0.4rem !important;
            }
            .efs-slide-title {
                font-size: 1.08rem;
                margin-bottom: 0.3rem;
            }
            .efs-slide-subtitle {
                font-size: 0.78rem;
                margin-bottom: 0.65rem;
            }
            .efs-feature-chip {
                font-size: 0.7rem;
                padding: 0.3rem 0.6rem;
                border-radius: 8px;
            }
            #efsCarousel .carousel-control-prev,
            #efsCarousel .carousel-control-next {
                top: auto;
                bottom: 8px;
                transform: none;
                width: 30px;
                height: 30px;
                margin: 0 10px;
                z-index: 5;
            }
            #efsCarousel .carousel-indicators {
                margin-bottom: 0.55rem;
            }
            .efs-card, .efs-contact-info, .efs-contact-form {
                padding: 1.5rem;
            }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <asp:ScriptManager ID="ScriptManager1" runat="server" EnablePartialRendering="true" />

        <!-- Sticky Glassmorphic Navbar -->
        <nav class="navbar navbar-expand-lg efs-navbar py-2">
            <div class="container">
                <asp:LinkButton ID="LinkButton4" CssClass="navbar-brand d-flex align-items-center gap-2" data-bs-toggle="tooltip" data-bs-placement="right" title="Employee Feedback System" runat="server">
                    <img src="Images/fulllogoefs2.png" alt="FS Logo" class="img-fluid" style="height: 48px; width: auto;" />
                    <span class="efs-brand-title d-none d-sm-inline">Employee Feedback System</span>
                </asp:LinkButton>

                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav" aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
                    <span class="navbar-toggler-icon"></span>
                </button>

                <div class="collapse navbar-collapse justify-content-end" id="navbarNav">
                    <ul class="navbar-nav align-items-lg-center gap-lg-2 mt-2 mt-lg-0">
                        <li class="nav-item">
                            <a class="nav-link efs-nav-link px-3" href="#how-it-works">How It Works</a>
                        </li>
                        <li class="nav-item">
                            <asp:LinkButton ID="LinkButton2" CssClass="nav-link efs-nav-link px-3" runat="server" OnClientClick="window.location='#contact'; return false;">Contact Us</asp:LinkButton>
                        </li>
                        <li class="nav-item dropdown ms-lg-2">
                            <a class="btn btn-efs-gradient dropdown-toggle" href="#" id="navbarLoginDropdown" role="button">
                                <i class="fas fa-right-to-bracket me-1"></i> Login
                            </a>

                            <ul class="dropdown-menu dropdown-menu-end p-3 efs-login-dropdown" id="loginDropdownMenu" aria-labelledby="navbarLoginDropdown">
                                <asp:UpdatePanel runat="server" UpdateMode="Conditional">
                                    <ContentTemplate>
                                        <div class="mb-2 pb-2 border-bottom">
                                            <h6 class="fw-bold mb-0 text-dark">Sign in to EFS</h6>
                                            <small class="text-muted">Admin &amp; Employee Portal</small>
                                        </div>

                                        <asp:Label ID="lblMessage" runat="server" ForeColor="Red" CssClass="text-danger small text-center mb-2 d-block fw-semibold"></asp:Label>

                                        <div class="mb-2">
                                            <label for="<%= txtUsername.ClientID %>" class="form-label small fw-semibold mb-1">Username</label>
                                            <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control" placeholder="Enter username"></asp:TextBox>
                                        </div>

                                        <div class="mb-3">
                                            <label for="<%= txtPassword.ClientID %>" class="form-label small fw-semibold mb-1">Password</label>
                                            <div class="input-group">
                                                <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="form-control" placeholder="Enter password"></asp:TextBox>
                                                <button type="button" class="btn btn-outline-secondary" id="togglePassword" aria-label="Toggle password visibility">
                                                    <i class="fas fa-eye"></i>
                                                </button>
                                            </div>
                                        </div>

                                        <asp:Button ID="btnLogin" runat="server" Text="Login" CssClass="btn btn-efs-gradient w-100" OnClick="btnLogin_Click" />
                                    </ContentTemplate>
                                </asp:UpdatePanel>
                            </ul>
                        </li>
                    </ul>
                </div>
            </div>
        </nav>

        <!-- Hero Carousel Banner (3 Uniform Slides) -->
        <section class="efs-hero-wrapper">
            <div class="container">
                <div id="efsCarousel" class="carousel slide carousel-fade" data-bs-ride="carousel" data-bs-interval="5000" data-bs-touch="true">
                    <div class="carousel-indicators">
                        <button type="button" data-bs-target="#efsCarousel" data-bs-slide-to="0" class="active" aria-current="true" aria-label="Slide 1"></button>
                        <button type="button" data-bs-target="#efsCarousel" data-bs-slide-to="1" aria-label="Slide 2"></button>
                        <button type="button" data-bs-target="#efsCarousel" data-bs-slide-to="2" aria-label="Slide 3"></button>
                    </div>

                    <div class="carousel-inner efs-carousel-inner">
                        <!-- Slide 1: Branded Hero Banner (Seamless Edge-to-Edge) -->
                        <div class="carousel-item active">
                            <div class="efs-slide-box">
                                <img src="Images/hero-banner.jpg" class="efs-banner-bg" alt="" aria-hidden="true" />
                                <img src="Images/hero-banner.jpg" class="efs-banner-img" alt="Employee Feedback System Banner" />
                            </div>
                        </div>

                        <!-- Slide 2: QR Feedback Workflow -->
                        <div class="carousel-item">
                            <div class="efs-slide-box">
                                <div class="efs-slide-content">
                                    <div class="row align-items-center g-4">
                                        <div class="col-md-7">
                                            <span class="efs-pill-badge mb-3">
                                                <i class="fas fa-qrcode text-warning"></i> QR-Powered Workflow
                                            </span>
                                            <h1 class="efs-slide-title">Scan, Rate &amp; Improve Every Interaction</h1>
                                            <p class="efs-slide-subtitle">
                                                Every employee gets a unique QR code for instant 1–5 star customer feedback on any phone.
                                            </p>
                                            <div class="d-flex flex-wrap gap-2">
                                                <span class="efs-feature-chip"><i class="fas fa-qrcode"></i> 1. Scan QR</span>
                                                <span class="efs-feature-chip"><i class="fas fa-star"></i> 2. Rate 1–5</span>
                                                <span class="efs-feature-chip"><i class="fas fa-bolt"></i> 3. Instant Save</span>
                                            </div>
                                        </div>
                                        <div class="col-md-5 d-none d-md-block">
                                            <div class="efs-slide-visual">
                                                <div class="d-flex align-items-center justify-content-between mb-3">
                                                    <div class="d-flex align-items-center gap-2">
                                                        <span class="badge rounded-pill text-bg-light text-dark px-2 py-1"><i class="fas fa-qrcode text-primary me-1"></i> QR Scan</span>
                                                        <i class="fas fa-arrow-right text-warning small"></i>
                                                        <span class="badge rounded-pill text-bg-warning text-dark px-2 py-1">5.0 ★</span>
                                                    </div>
                                                    <span class="small text-light opacity-75">Live</span>
                                                </div>
                                                <div class="p-3 rounded-3 mb-2" style="background: rgba(15, 23, 42, 0.55); border: 1px solid rgba(255,255,255,0.1);">
                                                    <div class="small text-light opacity-75 mb-1">Customer Rating</div>
                                                    <div class="fs-5 text-warning mb-1">
                                                        <i class="fas fa-star"></i>
                                                        <i class="fas fa-star"></i>
                                                        <i class="fas fa-star"></i>
                                                        <i class="fas fa-star"></i>
                                                        <i class="fas fa-star"></i>
                                                    </div>
                                                    <div class="small text-light opacity-75">&ldquo;Fast, polite &amp; helpful service!&rdquo;</div>
                                                </div>
                                                <div class="d-flex justify-content-between align-items-center small text-light opacity-75">
                                                    <span><i class="fas fa-mobile-screen-button me-1 text-info"></i> Mobile-First Form</span>
                                                    <span class="text-success fw-semibold"><i class="fas fa-check-circle me-1"></i> Verified</span>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Slide 3: Real-Time Analytics & Security -->
                        <div class="carousel-item">
                            <div class="efs-slide-box">
                                <div class="efs-slide-content">
                                    <div class="row align-items-center g-4">
                                        <div class="col-md-7">
                                            <span class="efs-pill-badge mb-3">
                                                <i class="fas fa-chart-line text-info"></i> Analytics &amp; Role-Based Security
                                            </span>
                                            <h2 class="efs-slide-title">Live Dashboards, Trends &amp; Excel Reports</h2>
                                            <p class="efs-slide-subtitle">
                                                Track team performance with live rating charts, role-based portals, and one-click Excel report downloads.
                                            </p>
                                            <div class="d-flex flex-wrap gap-2">
                                                <span class="efs-feature-chip"><i class="fas fa-user-shield"></i> Role Access</span>
                                                <span class="efs-feature-chip"><i class="fas fa-chart-pie"></i> Rating Trends</span>
                                                <span class="efs-feature-chip"><i class="fas fa-file-excel"></i> Excel Report</span>
                                            </div>
                                        </div>
                                        <div class="col-md-5 d-none d-md-block">
                                            <div class="efs-slide-visual">
                                                <div class="d-flex justify-content-between align-items-center mb-3">
                                                    <div>
                                                        <div class="small text-light opacity-75">Overall Performance</div>
                                                        <div class="fs-5 fw-bold">4.4 ★ <span class="small fw-normal text-success">+18%</span></div>
                                                    </div>
                                                    <span class="badge rounded-pill" style="background: rgba(99,102,241,0.28); border: 1px solid rgba(99,102,241,0.5);">Admin Portal</span>
                                                </div>
                                                <div class="d-flex align-items-end justify-content-between gap-2 px-2 pt-2 pb-1 mb-2 rounded-3" style="height: 82px; background: rgba(15, 23, 42, 0.55); border: 1px solid rgba(255,255,255,0.1);">
                                                    <div class="efs-mini-bar" style="height: 36px; opacity: 0.7;"></div>
                                                    <div class="efs-mini-bar" style="height: 52px; opacity: 0.85;"></div>
                                                    <div class="efs-mini-bar" style="height: 44px; opacity: 0.75;"></div>
                                                    <div class="efs-mini-bar" style="height: 64px; opacity: 0.9;"></div>
                                                    <div class="efs-mini-bar" style="height: 58px; opacity: 0.85;"></div>
                                                    <div class="efs-mini-bar" style="height: 70px;"></div>
                                                </div>
                                                <div class="d-flex justify-content-between align-items-center small text-light opacity-75">
                                                    <span><i class="fas fa-users me-1 text-warning"></i> 23 Employees</span>
                                                    <span><i class="fas fa-file-excel me-1 text-info"></i> Excel Report Ready</span>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <button class="carousel-control-prev" type="button" data-bs-target="#efsCarousel" data-bs-slide="prev">
                        <span class="carousel-control-prev-icon" aria-hidden="true"></span>
                        <span class="visually-hidden">Previous</span>
                    </button>
                    <button class="carousel-control-next" type="button" data-bs-target="#efsCarousel" data-bs-slide="next">
                        <span class="carousel-control-next-icon" aria-hidden="true"></span>
                        <span class="visually-hidden">Next</span>
                    </button>
                </div>
            </div>
        </section>

        <!-- Employee Feedback System & Video Split Section -->
        <section class="py-4">
            <div class="container">
                <div class="row g-4 align-items-stretch">
                    <!-- Left Content -->
                    <div class="col-lg-6">
                        <div class="efs-card">
                            <h2 class="fw-bold mb-3">Employee Feedback System</h2>
                            <p class="text-secondary mb-3">
                                An Employee Feedback System (EFS) is a digital platform that allows organizations to collect, manage, and analyze feedback about their employees from customers, supervisors, or peers—measuring service quality and overall satisfaction.
                            </p>
                            <p class="text-secondary mb-4">
                                Each employee is assigned a unique QR code that customers can scan to submit quick feedback. Data is stored securely and presented through role-based dashboards and reports.
                            </p>

                            <h6 class="fw-bold mb-3">User Roles</h6>
                            <div class="efs-role-item">
                                <div class="efs-role-badge"><i class="fas fa-user-shield"></i></div>
                                <div>
                                    <div class="fw-bold">Admin</div>
                                    <div class="small text-secondary">Manage employees, monitor feedback, and export reports.</div>
                                </div>
                            </div>
                            <div class="efs-role-item">
                                <div class="efs-role-badge"><i class="fas fa-user-tie"></i></div>
                                <div>
                                    <div class="fw-bold">Employee</div>
                                    <div class="small text-secondary">View personal feedback history, charts, and performance insights.</div>
                                </div>
                            </div>
                            <div class="efs-role-item mb-0">
                                <div class="efs-role-badge"><i class="fas fa-users"></i></div>
                                <div>
                                    <div class="fw-bold">Customer</div>
                                    <div class="small text-secondary">
                                        Submit instant feedback after service.
                                        <a href="https://www.youtube.com/embed/k8F2STwhttw?si=YIIe0huanCtFwMSi" target="_blank" class="fw-semibold text-decoration-none ms-1">
                                            Learn More <i class="fas fa-arrow-up-right-from-square fa-xs"></i>
                                        </a>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Right Video Section -->
                    <div class="col-lg-6" id="how-it-works">
                        <div class="efs-card d-flex flex-column justify-content-between">
                            <div>
                                <span class="badge rounded-pill text-bg-light border mb-2 px-3 py-2 text-primary fw-semibold">
                                    Quick Walkthrough
                                </span>
                                <h2 class="fw-bold mb-2">Watch How It Works?</h2>
                                <p class="text-secondary mb-4">
                                    See how QR code generation, customer feedback submission, and real-time performance dashboards work together.
                                </p>
                            </div>
                            <div class="ratio ratio-16x9 efs-video-frame" id="efsVideoContainer">
                                <div class="efs-video-facade" role="button" tabindex="0" onclick="loadWalkthroughVideo()" onkeydown="if(event.key==='Enter'||event.key===' '){event.preventDefault();loadWalkthroughVideo();}" aria-label="Play walkthrough video">
                                    <div class="efs-video-play-btn"><i class="fas fa-play ms-1"></i></div>
                                    <h6 class="fw-bold mb-1">Watch How EFS Works</h6>
                                    <span class="small text-light opacity-75">Click to load &amp; play walkthrough video</span>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Modern Split Contact Us Section -->
        <section id="contact" class="py-5">
            <div class="container">
                <div class="efs-contact-wrapper">
                    <div class="row g-0">
                        <!-- Left Dark Navy Info Panel -->
                        <div class="col-lg-4">
                            <div class="efs-contact-info">
                                <div>
                                    <span class="efs-pill-badge mb-3">
                                        <i class="fas fa-headset text-warning"></i> Support &amp; Inquiries
                                    </span>
                                    <h3 class="fw-bold mb-3">Contact Us</h3>
                                    <p class="text-light opacity-75 mb-4">
                                        Have questions about the Employee Feedback System or want a demo for your organization? Send us a message and our team will respond shortly.
                                    </p>
                                </div>
                                <div class="d-flex flex-column gap-3 small text-light opacity-75">
                                    <div><i class="fas fa-qrcode me-2 text-warning"></i> Instant QR Feedback Setup</div>
                                    <div><i class="fas fa-shield-halved me-2 text-warning"></i> Role-Based Secure Access</div>
                                    <div><i class="fas fa-chart-pie me-2 text-warning"></i> Real-Time Rating Analytics</div>
                                </div>
                            </div>
                        </div>

                        <!-- Right Form Panel -->
                        <div class="col-lg-8">
                            <div class="efs-contact-form">
                                <h4 class="fw-bold mb-4">Send us a Message</h4>
                                <div class="row g-3 needs-validation" id="contactForm" novalidate="novalidate">
                                    <!-- Name -->
                                    <div class="col-md-6">
                                        <label for="txtName" class="form-label fw-semibold small">Name</label>
                                        <asp:TextBox ID="txtName" runat="server" CssClass="form-control" Placeholder="Enter your name" />
                                        <div class="invalid-feedback">Please enter your name.</div>
                                    </div>

                                    <!-- Mobile Number -->
                                    <div class="col-md-6">
                                        <label for="txtMobile" class="form-label fw-semibold small">Mobile Number</label>
                                        <asp:TextBox ID="txtMobile" runat="server" CssClass="form-control" Placeholder="Enter 10-digit mobile number" />
                                        <div class="invalid-feedback">Please enter a valid 10-digit mobile number.</div>
                                    </div>

                                    <!-- Email -->
                                    <div class="col-12">
                                        <label for="txtEmail" class="form-label fw-semibold small">Email</label>
                                        <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" Placeholder="Enter your email" />
                                        <div class="invalid-feedback">Please enter a valid email address.</div>
                                    </div>

                                    <!-- Comments -->
                                    <div class="col-12">
                                        <label for="txtComments" class="form-label fw-semibold small">Comments</label>
                                        <asp:TextBox ID="txtComments" runat="server" CssClass="form-control fixedsize textcomment" TextMode="MultiLine" Rows="4" Placeholder="Please write your comments"></asp:TextBox>
                                        <div class="invalid-feedback">Please enter your comments.</div>
                                    </div>

                                    <!-- Submit Button -->
                                    <div class="col-12 mt-3">
                                        <asp:Button ID="btnSubmit" runat="server" Text="Send Message" CssClass="btn btn-efs-gradient px-5 py-2" OnClientClick="return validateForm('contact');" OnClick="btnSubmit_Click" />
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>
    </form>

    <!-- Footer -->
    <footer class="efs-footer py-4 mt-4">
        <div class="container d-flex flex-wrap justify-content-between align-items-center gap-3">
            <div class="d-flex align-items-center gap-2">
                <img src="Images/fulllogoefs2.png" alt="FS Logo" style="height: 28px; width: auto;" />
                <span class="small">Employee Feedback System &bull; Copyright &copy; 2026–2027</span>
            </div>
            <ul class="nav list-unstyled d-flex gap-3 mb-0">
                <li><a href="#" aria-label="Twitter"><i class="fab fa-twitter fa-lg"></i></a></li>
                <li><a href="#" aria-label="Instagram"><i class="fab fa-instagram fa-lg"></i></a></li>
                <li><a href="#" aria-label="Facebook"><i class="fab fa-facebook fa-lg"></i></a></li>
            </ul>
        </div>
    </footer>

    <script type="text/javascript">
        var loginDropdown;
        var isDropdownOpen = false;

        function initializeLoginDropdown() {
            const toggleBtn = document.getElementById("navbarLoginDropdown");
            if (!toggleBtn) return;

            if (!loginDropdown) {
                loginDropdown = new bootstrap.Dropdown(toggleBtn, {
                    autoClose: false
                });
            }

            toggleBtn.removeEventListener("click", toggleHandler);
            toggleBtn.addEventListener("click", toggleHandler);
        }

        function toggleHandler(e) {
            e.preventDefault();
            if (isDropdownOpen) {
                loginDropdown.hide();
            } else {
                loginDropdown.show();
            }
            isDropdownOpen = !isDropdownOpen;
        }

        function closeLoginDropdown() {
            if (loginDropdown && isDropdownOpen) {
                loginDropdown.hide();
                isDropdownOpen = false;
            }
        }

        function shouldCloseDropdown() {
            const lblMsg = document.getElementById('<%= lblMessage.ClientID %>');
            return lblMsg && lblMsg.innerText.trim() === "";
        }

        document.addEventListener("DOMContentLoaded", function () {
            initializeLoginDropdown();
            attachClearMessageEvents();
            clearValidationOnInput();
            if (typeof $ !== "undefined" && $.fn && $.fn.tooltip) {
                $('[data-bs-toggle="tooltip"]').tooltip();
            }
        });

        if (typeof Sys !== "undefined" && Sys.WebForms && Sys.WebForms.PageRequestManager) {
            Sys.WebForms.PageRequestManager.getInstance().add_endRequest(function () {
                initializeLoginDropdown();
                if (shouldCloseDropdown()) {
                    closeLoginDropdown();
                }
                attachClearMessageEvents();
                clearValidationOnInput();
                if (typeof $ !== "undefined" && $.fn && $.fn.tooltip) {
                    $('[data-bs-toggle="tooltip"]').tooltip();
                }
            });
        }

        function attachClearMessageEvents() {
            const lblMessage = document.getElementById('<%= lblMessage.ClientID %>');
            const clearMessage = () => {
                if (lblMessage) lblMessage.innerText = '';
            };

            const txtUsername = document.getElementById('<%= txtUsername.ClientID %>');
            const txtPassword = document.getElementById('<%= txtPassword.ClientID %>');

            if (txtUsername) txtUsername.addEventListener("input", clearMessage);
            if (txtPassword) txtPassword.addEventListener("input", clearMessage);

            const dropdownElement = document.getElementById('navbarLoginDropdown');
            if (dropdownElement) {
                dropdownElement.addEventListener('hidden.bs.dropdown', function () {
                    clearMessage();
                });
            }
        }

        function bindPasswordToggle() {
            const toggle = document.getElementById("togglePassword");
            if (toggle && !toggle.dataset.bound) {
                toggle.dataset.bound = "true";
                toggle.addEventListener("click", function () {
                    const passwordInput = document.getElementById("<%= txtPassword.ClientID %>");
                    const icon = this.querySelector("i");
                    if (passwordInput) {
                        const type = passwordInput.type === "password" ? "text" : "password";
                        passwordInput.type = type;
                        if (icon) {
                            icon.classList.toggle("fa-eye");
                            icon.classList.toggle("fa-eye-slash");
                        }
                    }
                });
            }
        }

        if (typeof Sys !== "undefined" && Sys.Application) {
            Sys.Application.add_load(bindPasswordToggle);
        } else {
            document.addEventListener("DOMContentLoaded", bindPasswordToggle);
        }

        function validateForm(formType) {
            if (formType === "contact") {
                var isValid = true;
                var nameInput = document.getElementById("txtName");
                var mobileInput = document.getElementById("txtMobile");
                var emailInput = document.getElementById("txtEmail");
                var commentsInput = document.getElementById("txtComments");

                var name = nameInput.value.trim();
                var mobile = mobileInput.value.trim();
                var email = emailInput.value.trim();
                var comments = commentsInput.value.trim();

                var emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
                var mobilePattern = /^\d{10}$/;

                if (name === "") { nameInput.classList.add("is-invalid"); isValid = false; } else { nameInput.classList.remove("is-invalid"); }
                if (!mobilePattern.test(mobile)) { mobileInput.classList.add("is-invalid"); isValid = false; } else { mobileInput.classList.remove("is-invalid"); }
                if (!emailPattern.test(email)) { emailInput.classList.add("is-invalid"); isValid = false; } else { emailInput.classList.remove("is-invalid"); }
                if (comments === "") { commentsInput.classList.add("is-invalid"); isValid = false; } else { commentsInput.classList.remove("is-invalid"); }

                return isValid;
            }
            return true;
        }

        function clearValidationOnInput() {
            ['txtName', 'txtMobile', 'txtEmail', 'txtComments'].forEach(function (id) {
                var input = document.getElementById(id);
                if (input && !input.dataset.bound) {
                    input.dataset.bound = "true";
                    input.addEventListener("input", function () {
                        input.classList.remove("is-invalid");
                    });
                }
            });
        }

        function loadWalkthroughVideo() {
            var container = document.getElementById("efsVideoContainer");
            if (!container || container.dataset.loaded === "true") return;
            container.dataset.loaded = "true";
            container.innerHTML = '<iframe src="https://www.youtube-nocookie.com/embed/k8F2STwhttw?autoplay=1" title="YouTube video" allow="autoplay; fullscreen" allowfullscreen></iframe>';
        }
    </script>
</body>
</html>
