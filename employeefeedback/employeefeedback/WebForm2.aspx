<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm2.aspx.cs" Inherits="employeefeedback.WebForm2" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <title>Employee Feedback System</title>
    <link rel="icon" type="image/png" href="Images/fulllogoefs2.png">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <meta http-equiv="Cache-Control" content="no-cache, no-store, must-revalidate" />
    <meta http-equiv="Pragma" content="no-cache" />
    <meta http-equiv="Expires" content="-1" />
    <meta name="robots" content="noarchive" />

    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.9.2/dist/umd/popper.min.js" integrity="sha384-IQsoLXl5PILFhosVNubq5LC7Qb9DXgDA9i+tQ8Zj3iwWAwPtgFTxbJ8NT4GN1R8p" crossorigin="anonymous"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/js/bootstrap.min.js" integrity="sha384-cVKIPhGWiC2Al4u+LWgxfKTRIcfu0JTxR+EQDz/bgldoEyl4H0zUF0QKbrJ0EcQF" crossorigin="anonymous"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js" ></script>
    
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css" rel="stylesheet" />

    
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>

   
    <script src="JavaScriptmain.js"></script>

    <style>
    .carousel-inner img {
        height: 600px;
        
    }

    .textcomment{
         resize: none;
    }

    @media (max-width: 768px) {
        .carousel-inner img {
            height: 300px;
        }
    }

    @media (max-width: 576px) {
        .carousel-inner img {
            height: 200px;
        }
    }
</style>


</head>
<body>

    <div class="container p-1">
    <form id="form1" runat="server">
        <!-- Navbar -->
        <nav class="navbar navbar-expand-lg navbar-light bg-light">
            <div class="container-fluid">
                <asp:LinkButton ID="LinkButton4" CssClass="navbar-brand d-flex align-items-center ms-3" data-bs-toggle="tooltip" data-bs-placement="right" title="Employee Feedback System" runat="server">
                    <img src="Images/fulllogoefs2.png" alt="Logo" class="img-fluid me-2" style="width: 85px; height: 65px;">
                </asp:LinkButton>

                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                    <span class="navbar-toggler-icon"></span>
                </button>

                <div class="collapse navbar-collapse justify-content-end" id="navbarNav">
                    <ul class="navbar-nav">
                        <li class="nav-item px-2">
                            <asp:LinkButton CssClass="nav-link text-dark" runat="server" ID="openQrPopup" data-bs-toggle="modal" data-bs-target="#qrModal">Login</asp:LinkButton>
                        </li>
                        <li class="nav-item px-2">
                            <asp:LinkButton ID="LinkButton2" CssClass="nav-link text-dark" runat="server">Contact Us</asp:LinkButton>
                        </li>
                    </ul>
                </div>
            </div>
        </nav>

        <!-- Header -->
        <div class="bg-light">
            <!-- How It Works & Video -->
           <div class="container mt-5 mb-4">
    <div class="row g-4">
        <!-- Left Content -->
        <div class="col-md-6">
            <h3 class="fw-bold">Employee Feedback System</h3>
            <p class="text-justify">
                An Employee Feedback System (EFS) is a digital platform that allows organizations to collect, manage, and analyze feedback about their employees from customers, supervisors, or peers. It provides a structured way to measure employee performance, service quality, behavior, and overall customer satisfaction.
            </p>
            <p class="text-justify">
                In a typical EFS, each employee is assigned a unique QR code, which customers can scan to give quick feedback through a user-friendly form. The system stores this data securely and presents it through dashboards and reports for administrators and employees to view. This helps identify strengths, improve weaknesses, and support professional development.
            </p>
            <p class="fw-semibold mb-1">The system includes multiple user roles:</p>
            <ul class="list-group list-group-flush mb-3">
                <li class="list-group-item">
                    <strong>Admins:</strong> Manage employees, monitor feedback, and generate reports.
                </li>
                <li class="list-group-item">
                    <strong>Employees:</strong> View their personal feedback and performance insights.
                </li>
                <li class="list-group-item">
                    <strong>Customers:</strong> Submit feedback after receiving a service.
                </li>
            </ul>
        </div>

        <!-- Right Video Section -->
        <div class="col-md-6">
            <h3 class="fw-bold">Watch How It Works?</h3>
            <div class="ratio ratio-16x9">
                <iframe src="https://www.youtube.com/embed/VIDEO_ID" title="YouTube video" allowfullscreen></iframe>
            </div>
            <div class="text-center mt-3">
                <a href="https://www.youtube.com" target="_blank" class="btn btn-primary">Watch on YouTube</a>
            </div>
        </div>
    </div>
</div>


             <!-- Carousel -->
             <div id="efsCarousel" class="carousel slide container" data-bs-ride="carousel">
                 <div class="carousel-inner rounded shadow-sm">
                     <div class="carousel-item active">
                         <img src="Images/banner1.png" class="d-block w-100" alt="Slide 1">
                     </div>
                     <div class="carousel-item">
                         <img src="Images/banner2.png" class="d-block w-100 " alt="Slide 2">
                     </div>
                     <div class="carousel-item">
                         <img src="Images/banner3.png" class="d-block w-100 "  alt="Slide 3">
                     </div>
                     <div class="carousel-item">
                         <img src="Images/banner4.png" class="d-block w-100" alt="Slide 4">
                     </div>
                 </div>
                 <button class="carousel-control-prev" type="button" data-bs-target="#efsCarousel" data-bs-slide="prev">
                     <span class="carousel-control-prev-icon"></span>
                 </button>
                 <button class="carousel-control-next" type="button" data-bs-target="#efsCarousel" data-bs-slide="next">
                     <span class="carousel-control-next-icon"></span>
                 </button>
             </div>



            <section class="py-5" style="background-color: #f8f9fa;">
        <div class="container">
            <h3 class="fw-bold text-center mb-5">Contact Us</h3>
            <div class="row justify-content-center">
                <div class="col-lg-8">
                    <div class="row g-3">
                        <!-- Name -->
                        <div class="col-md-6">
                            <label for="txtName" class="form-label">Name</label>
                            <asp:TextBox ID="txtName" runat="server" CssClass="form-control" Placeholder="Enter your name" />
                        </div>

                        <!-- Mobile Number -->
                        <div class="col-md-6">
                            <label for="txtMobile" class="form-label">Mobile Number</label>
                            <asp:TextBox ID="txtMobile" runat="server" CssClass="form-control" Placeholder="Enter your mobile number" />
                        </div>

                        <!-- Email -->
                        <div class="col-12">
                            <label for="txtEmail" class="form-label">Email</label>
                            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" Placeholder="Enter your email" />
                        </div>

                        <!-- Comments -->
                        <div class="col-12">
                            <label for="txtComments" class="form-label">Comments</label>
                            <asp:TextBox ID="txtComments" runat="server" CssClass="form-control fixedsize textcomment"  TextMode="MultiLine" Rows="4" Placeholder="Please write the Comments"></asp:TextBox>
                        </div>

                        <!-- Submit Button -->
                        <div class="col-12 text-center">
                            <asp:Button ID="btnSubmit" runat="server" Text="Submit" CssClass="btn btn-primary px-5" OnClientClick="return validateForm('contact');" />
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>


        </div>

        <!-- Login Modal -->
        <div class="modal fade" id="qrModal" tabindex="-1" aria-labelledby="qrModalLabel" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered">
                <div class="modal-content p-4">

                   <div class="position-relative text-center mb-3">
                        <!-- Close button at top-right -->
                        <button type="button" class="btn-close position-absolute top-0 end-0 m-2" data-bs-dismiss="modal" aria-label="Close"></button>

                        <!-- Centered logo and heading -->
                        <img src="Images/fulllogoefs2.png" alt="Company Logo" class="img-fluid mb-2" style="max-width: 120px;">
                        <h3 class="fw-bold">Employee Feedback System</h3>
                    </div>


                    <div class="card p-4 shadow rounded">
                        <h4 class="text-center mb-3">Login</h4>
                        <asp:Label ID="lblMessage" runat="server" ForeColor="Red" CssClass="text-center mb-2 d-block"></asp:Label>

                        <div class="mb-3">
                            <label for="<%= txtUsername.ClientID %>" class="form-label">Username</label>
                            <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control" placeholder="Username"></asp:TextBox>
                        </div>

                        <div class="mb-3">
                            <label for="<%= txtPassword.ClientID %>" class="form-label">Password</label>
                            <div class="input-group">
                                <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="form-control" placeholder="Password"></asp:TextBox>
                                <button type="button" class="btn btn-outline-secondary" id="togglePassword">
                                    <i class="fas fa-eye"></i>
                                </button>
                            </div>
                        </div>

                        <asp:Button ID="btnLogin" runat="server" Text="Login" CssClass="btn btn-primary w-100" OnClientClick="return validateForm('login');" />
                    </div>
                </div>
            </div>
        </div>

        <!-- Footer -->
        <footer class="d-flex flex-wrap justify-content-between align-items-center p-3 border-top bg-light mt-4">
            <div class="col-md-4 d-flex align-items-center">
                <span class="text-muted">&copy; 2025 Employee Feedback System</span>
            </div>

            <ul class="nav col-md-4 justify-content-end list-unstyled d-flex">
                <li class="ms-3"><a class="text-muted" href="#"><i class="fab fa-twitter fa-lg"></i></a></li>
                <li class="ms-3"><a class="text-muted" href="#"><i class="fab fa-instagram fa-lg"></i></a></li>
                <li class="ms-3"><a class="text-muted" href="#"><i class="fab fa-facebook fa-lg"></i></a></li>
            </ul>
        </footer>
    </form>
        </div>

    <!-- Toggle Password Visibility Script -->
    <script type="text/javascript">
        // Toggle password visibility
        document.getElementById("togglePassword")?.addEventListener("click", function () {
            const passwordInput = document.getElementById("<%= txtPassword.ClientID %>");
        const type = passwordInput.type === "password" ? "text" : "password";
        passwordInput.type = type;
        this.querySelector("i").classList.toggle("fa-eye");
        this.querySelector("i").classList.toggle("fa-eye-slash");
    });

        // Unified form validation
        function validateForm(formType) {
            if (formType === "login") {
                var username = document.getElementById("<%= txtUsername.ClientID %>").value.trim();
            var password = document.getElementById("<%= txtPassword.ClientID %>").value.trim();
              var message = "";; 

                if (username === "") {
                  message += "Username is required.\n";
                }

                if (password === "") {
                  message += "Password is required.\n";
                }

              if (message !== "") {
                    alert(message);
                    return false;
                }  
            }

            if (formType === "contact") {
                var name = document.getElementById("txtName").value.trim();
                var mobile = document.getElementById("txtMobile").value.trim();
                var email = document.getElementById("txtEmail").value.trim();
                var comments = document.getElementById("txtComments").value.trim();
                var emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
                var mobilePattern = /^\d{10}$/; // Only 10 digits

                if (name === "" || mobile === "" || email === "" || comments === "") {
                    alert("Please fill out all required fields.");
                    return false;
                }

                if (!mobilePattern.test(mobile)) {
                    alert("Please enter a valid 10-digit mobile number.");
                    return false;
                }

                if (!emailPattern.test(email)) {
                    alert("Please enter a valid email address.");
                    return false;
                }
            }


            return true; // All validations passed
        }

        // Enable Bootstrap tooltips
        $(document).ready(function () {
            $('[data-bs-toggle="tooltip"]').tooltip();
        });

        // Re-apply tooltips after partial postback (for UpdatePanel)
        Sys.WebForms.PageRequestManager.getInstance().add_endRequest(function () {
            $('[data-bs-toggle="tooltip"]').tooltip();
        });
    </script>

</body>
</html>
