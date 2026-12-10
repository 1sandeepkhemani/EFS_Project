<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/HeaderFooter.Master" CodeBehind="ChangePassword.aspx.cs" Inherits="employeefeedback.ChangePassword" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <div class="bg-light">
        <div class="mt-5 p-1 pt-3">
            <div class="row">
                <div class="col">
                    <h3 class="text-uppercase p-1">Change Password</h3>
                </div>
            </div>
        </div>

        <div class="p1">
            <div class="container mt-3">

                <div class="mb-3">
                    <label for="txtCurrentPassword">Current Password:</label>
                    <div class="input-group">
                        <asp:TextBox ID="txtCurrentPassword" runat="server" CssClass="form-control" TextMode="Password"></asp:TextBox>
                        <button type="button" class="btn btn-outline-secondary" id="togglePasswordCurrent">
                            <i class="fas fa-eye"></i>
                        </button>
                    </div>
                    <span id="currentPasswordError" class="text-danger"></span>
                </div>

                <div class="mb-3">
                    <label for="txtNewPassword">New Password:</label>
                    <div class="input-group">
                        <asp:TextBox ID="txtNewPassword" runat="server" CssClass="form-control" TextMode="Password"></asp:TextBox>
                        <button type="button" class="btn btn-outline-secondary" id="togglePasswordNew">
                            <i class="fas fa-eye"></i>
                        </button>
                    </div>
                    <span id="newPasswordError" class="text-danger"></span>
                </div>

                <div class="mb-3">
                    <label for="txtConfirmPassword">Confirm New Password:</label>
                    <div class="input-group">
                        <asp:TextBox ID="txtConfirmPassword" runat="server" CssClass="form-control" TextMode="Password"></asp:TextBox>
                        <button type="button" class="btn btn-outline-secondary" id="togglePasswordConfirm">
                            <i class="fas fa-eye"></i>
                        </button>
                    </div>
                    <span id="confirmPasswordError" class="text-danger"></span>
                </div>

                <asp:Button ID="btnChangePassword" runat="server" CssClass="btn btn-primary" Text="Change Password" OnClientClick="return validateForm();" OnClick="btnChangePassword_Click" />
            </div>
        </div>
    </div>

    <!-- Include FontAwesome for icons -->
    <script src="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.3/js/all.min.js"></script>

    <script>
        document.addEventListener("DOMContentLoaded", function () {
            // Eye toggle functionality
            document.getElementById('togglePasswordCurrent').addEventListener('click', function () {
                togglePassword('<%= txtCurrentPassword.ClientID %>', 'togglePasswordCurrent');
            });
            document.getElementById('togglePasswordNew').addEventListener('click', function () {
                togglePassword('<%= txtNewPassword.ClientID %>', 'togglePasswordNew');
            });
            document.getElementById('togglePasswordConfirm').addEventListener('click', function () {
                togglePassword('<%= txtConfirmPassword.ClientID %>', 'togglePasswordConfirm');
            });

            // Clear error on input
            document.querySelectorAll(".form-control").forEach(function (input) {
                input.addEventListener("input", function () {
                    this.classList.remove("is-invalid");
                    this.style.border = "1px solid #ced4da";

                    let parent = this.closest(".mb-3");
                    if (parent) {
                        const errorSpan = parent.querySelector(".text-danger");
                        if (errorSpan) errorSpan.innerText = "";
                    }
                });
            });
        });

        function togglePassword(inputId, buttonId) {
            const input = document.getElementById(inputId);
            const button = document.getElementById(buttonId);

            if (input.type === "password") {
                input.type = "text";
                button.innerHTML = '<i class="fas fa-eye-slash"></i>';
            } else {
                input.type = "password";
                button.innerHTML = '<i class="fas fa-eye"></i>';
            }
        }

        function validateForm() {
            var currentPassword = document.getElementById('<%= txtCurrentPassword.ClientID %>');
            var newPassword = document.getElementById('<%= txtNewPassword.ClientID %>');
            var confirmPassword = document.getElementById('<%= txtConfirmPassword.ClientID %>');

            var isValid = true;

            // Reset all errors
            resetError(currentPassword, "currentPasswordError");
            resetError(newPassword, "newPasswordError");
            resetError(confirmPassword, "confirmPasswordError");

            if (currentPassword.value.trim() === "") {
                setError(currentPassword, "currentPasswordError", "Current password is required.");
                isValid = false;
            }

            if (newPassword.value.trim() === "") {
                setError(newPassword, "newPasswordError", "New password is required.");
                isValid = false;
            } else if (newPassword.value.trim().length < 6) {
                setError(newPassword, "newPasswordError", "Password must be at least 6 characters long.");
                isValid = false;
            }

            if (confirmPassword.value.trim() === "") {
                setError(confirmPassword, "confirmPasswordError", "Please confirm your new password.");
                isValid = false;
            } else if (newPassword.value.trim() !== confirmPassword.value.trim()) {
                setError(confirmPassword, "confirmPasswordError", "Passwords do not match.");
                isValid = false;
            }

            return isValid;
        }

        function setError(inputElement, errorElementId, message) {
            inputElement.classList.add("is-invalid");
            inputElement.style.border = "1px solid red";
            document.getElementById(errorElementId).innerText = message;
        }

        function resetError(inputElement, errorElementId) {
            inputElement.classList.remove("is-invalid");
            inputElement.style.border = "1px solid #ced4da";
            document.getElementById(errorElementId).innerText = "";
        }
    </script>

</asp:Content>
