
<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/HeaderFooter.Master" CodeBehind="AddEmployee.aspx.cs" Inherits="employeefeedback.AddEmployee" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

<div class="bg-light">
    <div class="mt-5 p-1 pt-3">
        <div class="row">
            <div class="col">
                <h3 class="text-uppercase p-1">Add Employee</h3>
            </div>
        </div>  
    </div>

    <div class="p-1">
        <div class="container mt-3">
            
            <div class="row">
            <div class="col-md-6 mb-3">
                <label class="form-label">First Name</label>
                <asp:TextBox ID="txtFirstName" runat="server" CssClass="form-control" Placeholder="First Name" />
                <span class="text-danger"></span>
            </div>
            <div class="col-md-6 mb-3">
                <label class="form-label">Last Name</label>
                <asp:TextBox ID="txtLastName" runat="server" CssClass="form-control" Placeholder="Last Name" />
                <span class="text-danger"></span>
            </div>
        </div>


            <div class="mb-3">
                <label class="form-label">Mobile No</label>
                <asp:TextBox ID="txtMobile" runat="server" CssClass="form-control" Placeholder="Mobile No" />
                <span class="text-danger"></span>
            </div>

            <div class="mb-3">
                <label class="form-label">Username</label>
                <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control" Placeholder="Username" />
                <span class="text-danger"></span>
            </div>

          <div class="mb-3">
    <label class="form-label">Password</label>
    <div class="input-group">
        <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" TextMode="Password" Placeholder="Password" />
        <button type="button" class="btn btn-outline-secondary" id="togglePassword">
            <i class="fas fa-eye"></i>
        </button>
    </div>
    <span class="text-danger" id="passwordError"></span>
</div>


            <div class="mb-3">
                <label class="form-label" for="ddlRole">Role</label>
                <asp:DropDownList ID="ddlRole" runat="server" CssClass="form-control">
                    <asp:ListItem Text="Select Role" Value="" />
                    <asp:ListItem Text="Employee" Value="Employee" />
                    <asp:ListItem Text="Admin" Value="Admin" />
                </asp:DropDownList>
                <span class="text-danger"></span>
            </div>

            <div class="mb-3">
                <label class="form-label">Upload Image</label>
                <asp:FileUpload ID="fulPhoto" runat="server" CssClass="form-control" />
                <span class="text-danger"></span>
            </div>

            <div class="mb-3">
                <label class="form-label">Address</label>
                <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control" Placeholder="Address" />
            </div>

            <asp:Button ID="btnSubmit" runat="server" CssClass="btn btn-primary" Text="Submit" OnClick="btnSubmit_Click" OnClientClick="return validateForm();" />
        </div>
    </div>
</div>

<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css" rel="stylesheet" />

<script>
    function validateForm() {
        let isValid = true;

        // Clear previous errors
        document.querySelectorAll(".text-danger").forEach(e => e.innerText = "");
        document.querySelectorAll(".form-control").forEach(e => e.classList.remove("is-invalid"));

        // Get form elements
        let fname = document.getElementById("<%= txtFirstName.ClientID %>");
        let lname = document.getElementById("<%= txtLastName.ClientID %>");
        let mobile = document.getElementById("<%= txtMobile.ClientID %>");
        let username = document.getElementById("<%= txtUsername.ClientID %>");
        let password = document.getElementById("<%= txtPassword.ClientID %>");
        let role = document.getElementById("<%= ddlRole.ClientID %>");
        let fileInput = document.getElementById("<%= fulPhoto.ClientID %>");

        // Validate fields
        if (!fname.value.trim()) {
            setError(fname, "Please enter First Name");
            isValid = false;
        }
        if (!lname.value.trim()) {
            setError(lname, "Please enter Last Name");
            isValid = false;
        }
        if (!mobile.value.trim().match(/^\d{10}$/)) {
            setError(mobile, "Enter a valid 10-digit Mobile Number");
            isValid = false;
        }
        if (!username.value.trim()) {
            setError(username, "Please enter a Username");
            isValid = false;
        }
        if (!password.value.trim() || password.value.length < 6) {
            setError(password, "Password must be at least 6 characters");
            isValid = false;
        }
        if (!role.value.trim()) {
            setError(role, "Please select a Role");
            isValid = false;
        }
        if (fileInput.files.length > 0) {
            let fileSize = fileInput.files[0].size;
            if (fileSize > 100 * 1024) {
                setError(fileInput, "Photo size should be less than 100KB");
                isValid = false;
            }
        }

        return isValid;
    }

    function setError(input, message) {
        input.classList.add("is-invalid");
        let parent = input.closest(".mb-3");
        if (parent) {
            const errorSpan = parent.querySelector(".text-danger");
            if (errorSpan) errorSpan.innerText = message;
        }
    }

    document.addEventListener("DOMContentLoaded", function () {
        document.querySelectorAll(".form-control").forEach(function (input) {
            input.addEventListener("input", function () {
                this.classList.remove("is-invalid");
                let parent = this.closest(".mb-3");
                if (parent) {
                    const errorSpan = parent.querySelector(".text-danger");
                    if (errorSpan) errorSpan.innerText = "";
                }
            });
        });
    });

    // Toggle password visibility
    $(document).ready(function () {
        $("#togglePassword").click(function () {
            var input = $("#<%= txtPassword.ClientID %>");
            var icon = $(this).find("i");
            if (input.attr("type") === "password") {
                input.attr("type", "text");
                icon.removeClass("fa-eye").addClass("fa-eye-slash");
            } else {
                input.attr("type", "password");
                icon.removeClass("fa-eye-slash").addClass("fa-eye");
            }
        });
    });
</script>


</asp:Content>
