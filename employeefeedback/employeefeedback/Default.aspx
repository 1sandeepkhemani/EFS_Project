<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="employeefeedback.Default" %>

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

       <script src="https://code.jquery.com/jquery-3.6.4.min.js"></script>

  <!--  <script src="JavaScriptmain.js"></script> -->

    <style>
    .carousel-inner img {
        height: 600px;
        
    }

    .textcomment{
         resize: none;
    }

    @media (max-width: 768px) {
        .carousel-inner img {
            height: 400px;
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

        <asp:ScriptManager ID="ScriptManager1" runat="server" EnablePartialRendering="true">
        
        </asp:ScriptManager>

        <!-- Navbar -->
        <nav class="navbar navbar-expand-lg navbar-light bg-light" style="position: relative; z-index: 1040;">
            <div class="container-fluid">
                <asp:LinkButton ID="LinkButton4" CssClass="navbar-brand d-flex align-items-center ms-3" data-bs-toggle="tooltip" data-bs-placement="right" title="Employee Feedback System" runat="server">
                    <img src="Images/fulllogoefs2.png" alt="Logo" class="img-fluid me-2" style="width: 85px; height: 65px;">
                </asp:LinkButton>

                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                    <span class="navbar-toggler-icon"></span>
                </button>

                <div class="collapse navbar-collapse justify-content-end" id="navbarNav">
                    <ul class="navbar-nav">
                       <li class="nav-item dropdown px-2">
                        <a class="nav-link dropdown-toggle text-dark" href="#" id="navbarLoginDropdown" role="button">
                            Login
                        </a>

        <ul class="dropdown-menu dropdown-menu-end p-3 shadow" id="loginDropdownMenu" aria-labelledby="navbarLoginDropdown" style="min-width: 320px; z-index: 1050;">
            <asp:UpdatePanel runat="server" UpdateMode="Conditional">
            <ContentTemplate>        

                <!-- Message Label -->
                 <asp:Label ID="lblMessage" runat="server" ForeColor="Red" CssClass="text-danger text-center mb-3 d-block"></asp:Label>

                <!-- Username -->
                <div class="mb-2">

                    <label for="<%= txtUsername.ClientID %>" class="form-label fw-semibold">Username</label>
                    <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control" placeholder="Enter username"></asp:TextBox>
           
                </div>

                <!-- Password -->
                <div class="mb-2">
                    <label for="<%= txtPassword.ClientID %>" class="form-label fw-semibold">Password</label>
                    <div class="input-group">
                    <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="form-control" placeholder="Enter password"></asp:TextBox>
                    <button type="button" class="btn btn-outline-secondary" id="togglePassword">
                        <i class="fas fa-eye"></i>
                    </button>
                    </div>

                </div>

                <!-- Login Button -->
                <asp:Button ID="btnLogin" runat="server" Text="Login" CssClass="btn btn-primary w-100 fw-semibold" OnClick="btnLogin_Click" /> 
       
                </ContentTemplate>
                 </asp:UpdatePanel>
                </ul>
            </li>
                        <li class="nav-item px-2">
                            <asp:LinkButton ID="LinkButton2" CssClass="nav-link text-dark" runat="server" OnClientClick="window.location='#contact'; return false;">Contact Us</asp:LinkButton>
                        </li>
                    </ul>
                </div>
            </div>
        </nav>

        <!-- Header -->
        <div class="bg-light">
            <!-- How It Works & Video -->
           <div class="mt-5 p-1 pt-3">
    <div class="row g-4 p-1">
        <!-- Left Content -->
        <div class="col-md-6">
            <h3>Employee Feedback System</h3>
            <p class="text-justify">
                An Employee Feedback System (EFS) is a digital platform that allows organizations to collect, manage, and analyze feedback about their employees from customers, supervisors, or peers. It provides a structured way to measure employee performance, service quality, behavior, and overall customer satisfaction.
            </p>
            <p class="text-justify">
                In a typical EFS, each employee is assigned a unique QR code, which customers can scan to give quick feedback through a user-friendly form. The system stores this data securely and presents it through dashboards and reports for administrators and employees to view. This helps identify strengths, improve weaknesses, and support professional development.
            </p>
                <p class="fw-semibold mb-0">The system includes multiple user roles:</p>

            <ul class="list-group list-group-flush mb-3">
                <li class="list-group-item">
                    <strong>Admin:</strong> Manage employees, monitor feedback, and generate reports.
                </li>
                <li class="list-group-item">
                    <strong>Employee:</strong> View their personal feedback and performance insights.
                </li>
                <li class="list-group-item">
                    <strong>Customer:</strong> Submit feedback after receiving a service.  <a href="https://www.youtube.com/embed/k8F2STwhttw?si=YIIe0huanCtFwMSi" target="_blank" class="link-primary link-offset-2 link-underline-opacity-0 link-underline-opacity-100-hover">
                         Learn More in Video
                     </a>
                </li>
            </ul>
        </div>

        <!-- Right Video Section -->
        <div class="col-md-6">
            <h3>Watch How It Works?</h3>
            <div class="ratio ratio-16x9">
                <iframe src="https://www.youtube.com/embed/k8F2STwhttw?si=YIIe0huanCtFwMSi" title="YouTube video" allow="autoplay; fullscreen" allowfullscreen></iframe>
             
            </div>
        </div>
    </div>
</div>

               <div class="p1">
       <div class="mt-3">
             <!-- Carousel -->
             <div id="efsCarousel" class="carousel slide container" data-bs-ride="carousel">
                 <div class="carousel-inner rounded shadow-sm">
                     <div class="carousel-item active">
                         <img src="https://res.cloudinary.com/dcy1hncla/image/upload/v1744262658/banner1_tceiyu.png" class="d-block w-100" alt="Slide 1">
                     </div>
                     <div class="carousel-item">
                         <img src="https://res.cloudinary.com/dcy1hncla/image/upload/v1744262660/banner2_gtuiev.png" class="d-block w-100 " alt="Slide 2">
                     </div>
                     <div class="carousel-item">
                         <img src="https://res.cloudinary.com/dcy1hncla/image/upload/v1744262652/banner3_utgmla.png" class="d-block w-100 "  alt="Slide 3">
                     </div>
                     <div class="carousel-item">
                         <img src="https://res.cloudinary.com/dcy1hncla/image/upload/v1744262652/banner4_qiiesh.png" class="d-block w-100" alt="Slide 4">
                     </div>
                 </div>
                 <button class="carousel-control-prev" type="button" data-bs-target="#efsCarousel" data-bs-slide="prev">
                     <span class="carousel-control-prev-icon"></span>
                 </button>
                 <button class="carousel-control-next" type="button" data-bs-target="#efsCarousel" data-bs-slide="next">
                     <span class="carousel-control-next-icon"></span>
                 </button>
             </div>
            </div>
                   </div>


          <section id="contact" class="py-5" style="background-color: #f8f9fa;">
    <div class="container">
        <h3 class="fw-bold text-center mb-5">Contact Us</h3>
        <div class="row justify-content-center">
            <div class="col-lg-8">
                <div class="row g-3 needs-validation" id="contactForm" novalidate>
                    <!-- Name -->
                    <div class="col-md-6">
                        <label for="txtName" class="form-label">Name</label>
                        <asp:TextBox ID="txtName" runat="server" CssClass="form-control" Placeholder="Enter your name" />
                        <div class="invalid-feedback">Please enter your name.</div>
                    </div>

                    <!-- Mobile Number -->
                    <div class="col-md-6">
                        <label for="txtMobile" class="form-label">Mobile Number</label>
                        <asp:TextBox ID="txtMobile" runat="server" CssClass="form-control" Placeholder="Enter your mobile number" />
                        <div class="invalid-feedback">Please enter a valid 10-digit mobile number.</div>
                    </div>

                    <!-- Email -->
                    <div class="col-12">
                        <label for="txtEmail" class="form-label">Email</label>
                        <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" Placeholder="Enter your email" />
                        <div class="invalid-feedback">Please enter a valid email address.</div>
                    </div>

                    <!-- Comments -->
                    <div class="col-12">
                        <label for="txtComments" class="form-label">Comments</label>
                        <asp:TextBox ID="txtComments" runat="server" CssClass="form-control fixedsize textcomment" TextMode="MultiLine" Rows="4" Placeholder="Please write the Comments"></asp:TextBox>
                        <div class="invalid-feedback">Please enter your comments.</div>
                    </div>

                    <!-- Submit Button -->
                    <div class="col-12 text-center">
                        <asp:Button ID="btnSubmit" runat="server" Text="Submit" CssClass="btn btn-primary px-5" OnClientClick="return validateForm('contact');" OnClick="btnSubmit_Click" />
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>



        </div>

            </form>
        <!-- Footer -->
        <footer class="d-flex flex-wrap justify-content-between align-items-center p-3 border-top bg-light mt-4">
            <div class="col-md-4 d-flex align-items-center">
                <span class="text-muted">Copyright &copy; 2025</span>
            </div>

            <ul class="nav col-md-4 justify-content-end list-unstyled d-flex">
                <li class="ms-3"><a class="text-muted" href="#"><i class="fab fa-twitter fa-lg"></i></a></li>
                <li class="ms-3"><a class="text-muted" href="#"><i class="fab fa-instagram fa-lg"></i></a></li>
                <li class="ms-3"><a class="text-muted" href="#"><i class="fab fa-facebook fa-lg"></i></a></li>
            </ul>
        </footer>

        </div>

    <script type="text/javascript">

        var loginDropdown;
        var isDropdownOpen = false;

        function initializeLoginDropdown() {
            const toggleBtn = document.getElementById("navbarLoginDropdown");

            if (!loginDropdown) {
                loginDropdown = new bootstrap.Dropdown(toggleBtn, {
                    autoClose: false
                });
            }

            // Prevent duplicate handler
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

        // Only close if login is successful
        function shouldCloseDropdown() {
            const lblMsg = document.getElementById('<%= lblMessage.ClientID %>');
            return lblMsg && lblMsg.innerText.trim() === "";
        }

        // Attach after UpdatePanel request
        Sys.WebForms.PageRequestManager.getInstance().add_endRequest(function () {
            initializeLoginDropdown();

            if (shouldCloseDropdown()) {
                closeLoginDropdown(); // close only if no error message
            }
        });

        document.addEventListener("DOMContentLoaded", function () {
            initializeLoginDropdown();
        });



        function attachClearMessageEvents() {
            const lblMessage = document.getElementById('<%= lblMessage.ClientID %>');

              const clearMessage = () => {
                  if (lblMessage) lblMessage.innerText = '';
              };

              const txtUsername = document.getElementById('<%= txtUsername.ClientID %>');
            const txtPassword = document.getElementById('<%= txtPassword.ClientID %>');

            if (txtUsername) txtUsername.addEventListener("input", clearMessage);
            if (txtPassword) txtPassword.addEventListener("input", clearMessage);

            // Clear message when dropdown closes
            const dropdownElement = document.getElementById('navbarLoginDropdown');
            if (dropdownElement) {
                dropdownElement.addEventListener('hidden.bs.dropdown', function () {
                    clearMessage();
                });
            }
        }

        // Initial load
        document.addEventListener("DOMContentLoaded", function () {
            attachClearMessageEvents();
        });

        // Rebind after UpdatePanel partial postback
        Sys.WebForms.PageRequestManager.getInstance().add_endRequest(function () {
            attachClearMessageEvents();
        });

       
        function bindPasswordToggle() {
            const toggle = document.getElementById("togglePassword");
            if (toggle) {
                toggle.addEventListener("click", function () {
                    const passwordInput = document.getElementById("<%= txtPassword.ClientID %>");
                const icon = this.querySelector("i");

                if (passwordInput) {
                    const type = passwordInput.type === "password" ? "text" : "password";
                    passwordInput.type = type;

                    icon.classList.toggle("fa-eye");
                    icon.classList.toggle("fa-eye-slash");
                }
            });
            }
        }

        // Bind on initial load and every UpdatePanel postback
        Sys.Application.add_load(bindPasswordToggle);

        // Unified form validation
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

                // Name validation
                if (name === "") {
                    nameInput.classList.add("is-invalid");
                    isValid = false;
                } else {
                    nameInput.classList.remove("is-invalid");
                }

                // Mobile validation
                if (!mobilePattern.test(mobile)) {
                    mobileInput.classList.add("is-invalid");
                    isValid = false;
                } else {
                    mobileInput.classList.remove("is-invalid");
                }

                // Email validation
                if (!emailPattern.test(email)) {
                    emailInput.classList.add("is-invalid");
                    isValid = false;
                } else {
                    emailInput.classList.remove("is-invalid");
                }

                // Comments validation
                if (comments === "") {
                    commentsInput.classList.add("is-invalid");
                    isValid = false;
                } else {
                    commentsInput.classList.remove("is-invalid");
                }

                return isValid;
            }

            return true;
        }

        function clearValidationOnInput() {
            ['txtName', 'txtMobile', 'txtEmail', 'txtComments'].forEach(function (id) {
                var input = document.getElementById(id);
                if (input) {
                    input.addEventListener("input", function () {
                        input.classList.remove("is-invalid");
                    });
                }
            });
        }

        document.addEventListener("DOMContentLoaded", clearValidationOnInput);
        Sys.WebForms.PageRequestManager.getInstance().add_endRequest(clearValidationOnInput);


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
