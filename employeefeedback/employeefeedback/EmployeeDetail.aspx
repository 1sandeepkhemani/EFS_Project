<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/HeaderFooter.Master" CodeBehind="EmployeeDetail.aspx.cs" Inherits="employeefeedback.EmployeeDetail" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="bg-light">
        <div class="mt-5 p-1 pt-3">
            <div class="col d-flex justify-content-center">
                <div class="card w-75 m-4">
                    <div class="card-body p-2">
                        <div class="card-text">
                            <div class="row">
                                <!-- Employee Photo and QR Code -->
                                <div class="col-lg-3 col-sm-12">
                                    <table class="table table-bordered">
                                        <tr>
                                            <td colspan="2">
                                                <img id="imgPhoto" runat="server" class="img-thumbnail rounded-circle d-block mx-auto" 
                                                     style="width: 150px; height: 150px; object-fit: fill;" />
                                            </td>
                                        </tr>

                                        <tr>
                                            <td class="text-center align-middle" colspan="2">
                    
                                                <asp:HyperLink ID="hlFeedbackDetails" runat="server" CssClass="text-decoration-none"  data-bs-toggle="tooltip" data-bs-placement="left" title="View Feedback Details" >
                                          
                                                <p class="text-muted" style="font-size: medium; color:black;">
                                                    <span class="stars d-inline-block" id="starsRating" runat="server" data-rating="0"></span>
                                                    [<span id="lblAverageRating" style="color:black;" runat="server">0</span>/
                                                    <span id="lblTotalFeedback" style="color:black;" runat="server">0</span>]
                                                </p>
                                                </asp:HyperLink>
                                            </td>
                                        </tr>

                                        <tr class="text-center" id="leavingqrpopup" runat="server" >
                                              <td>
                                                 <a id="openQrPopup" runat="server" data-bs-toggle="modal" data-bs-target="#qrModal" style="cursor: pointer;">
                                                      <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" fill="currentColor" class="bi bi-qr-code" viewBox="0 0 16 16"  data-bs-toggle="tooltip" data-bs-placement="left" title="Open QR">
                                                          <path d="M2 2h2v2H2z"/>
                                                          <path d="M6 0v6H0V0zM5 1H1v4h4zM4 12H2v2h2z"/>
                                                          <path d="M6 10v6H0v-6zm-5 1v4h4v-4zm11-9h2v2h-2z"/>
                                                          <path d="M10 0v6h6V0zm5 1v4h-4V1zM8 1V0h1v2H8v2H7V1zm0 5V4h1v2zM6 8V7h1V6h1v2h1V7h5v1h-4v1H7V8zm0 0v1H2V8H1v1H0V7h3v1zm10 1h-1V7h1zm-1 0h-1v2h2v-1h-1zm-4 0h2v1h-1v1h-1zm2 3v-1h-1v1h-1v1H9v1h3v-2zm0 0h3v1h-2v1h-1zm-4-1v1h1v-2H7v1z"/>
                                                          <path d="M7 12h1v3h4v1H7zm9 2v2h-3v-1h2v-1z"/>
                                                      </svg>
                                                  </a>
                                              </td>
                                       
                                        </tr>

                                            
                                          
                                       

                                    </table>
                                </div>

                                <!-- Employee Details -->
                                <div class="col-lg-9 col-sm-12">
                                    <table class="table table-bordered">
                                        <tr>
                                            <th>Employee ID</th>
                                            <td><asp:Label ID="lblEmployeeID" runat="server"></asp:Label></td>
                                        </tr>
                                        <tr>
                                            <th>Name</th>
                                            <td><asp:Label ID="lblName" runat="server"></asp:Label></td>
                                        </tr>
                                        <tr>
                                            <th>Mobile</th>
                                            <td><asp:Label ID="lblMobile" runat="server"></asp:Label></td>
                                        </tr>
                                        <tr>
                                            <th>Address</th>
                                            <td><asp:Label ID="lblAddress" runat="server"></asp:Label></td>
                                        </tr>
                                        <tr>
                                            <th>Role</th>
                                            <td><asp:Label ID="lblPosition" runat="server"></asp:Label></td>
                                        </tr>
                                        <tr>
                                            <th>Status</th>
                                            <td><asp:Label ID="lblStatus" runat="server"></asp:Label></td>
                                        </tr>
                                        <tr>
                                            <th>Joining Date</th>
                                            <td><asp:Label ID="lblJoiningDate" runat="server"></asp:Label></td>
                                        </tr>

                                        <tr  id="leavingrow" runat="server">
                                            <th>Leaving Date</th>
                                            <td><asp:Label ID="lblLeavingDate" runat="server"></asp:Label></td>
                                        </tr>

                                    </table>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- QR Code Modal -->
    <div class="modal fade" id="qrModal" tabindex="-1" aria-labelledby="qrModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content" style="width: 400px; margin: auto;">
                <div class="modal-header">
                    <h5 class="modal-title" id="qrModalLabel">QR Code</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body text-center">


                     <div class="card border rounded-3 shadow p-2" id="qrCard">
                     <div class="card-body" style="border:2px solid">
                        <img src="Images/fulllogoefs2.png" alt="EFS Logo" class="img-fluid mx-auto" style="max-width: 80px;">

 
                        <h6 class="fw-bold mt-2">HOW WAS YOUR EXPERIENCE TODAY?</h6>

   
                        <div class="d-flex justify-content-center mt-2 gap-2">
                                <span style="font-size: 40px; margin: 0 6px;"><svg xmlns="http://www.w3.org/2000/svg" width="30" height="30" fill="#0d6efd" class="bi bi-emoji-frown" viewBox="0 0 16 16">
                                  <path d="M8 15A7 7 0 1 1 8 1a7 7 0 0 1 0 14m0 1A8 8 0 1 0 8 0a8 8 0 0 0 0 16"/>
                                  <path d="M4.285 12.433a.5.5 0 0 0 .683-.183A3.5 3.5 0 0 1 8 10.5c1.295 0 2.426.703 3.032 1.75a.5.5 0 0 0 .866-.5A4.5 4.5 0 0 0 8 9.5a4.5 4.5 0 0 0-3.898 2.25.5.5 0 0 0 .183.683M7 6.5C7 7.328 6.552 8 6 8s-1-.672-1-1.5S5.448 5 6 5s1 .672 1 1.5m4 0c0 .828-.448 1.5-1 1.5s-1-.672-1-1.5S9.448 5 10 5s1 .672 1 1.5"/>
                                    </svg>
                                </span>

                                <span style="font-size: 40px; margin: 0 6px;"><svg xmlns="http://www.w3.org/2000/svg" width="30" height="30" fill="#0d6efd" class="bi bi-emoji-neutral" viewBox="0 0 16 16">
                                  <path d="M8 15A7 7 0 1 1 8 1a7 7 0 0 1 0 14m0 1A8 8 0 1 0 8 0a8 8 0 0 0 0 16"/>
                                  <path d="M4 10.5a.5.5 0 0 0 .5.5h7a.5.5 0 0 0 0-1h-7a.5.5 0 0 0-.5.5m3-4C7 5.672 6.552 5 6 5s-1 .672-1 1.5S5.448 8 6 8s1-.672 1-1.5m4 0c0-.828-.448-1.5-1-1.5s-1 .672-1 1.5S9.448 8 10 8s1-.672 1-1.5"/>
                                    </svg>
                                </span>

                                <span style="font-size: 40px; margin: 0 6px;"><svg xmlns="http://www.w3.org/2000/svg" width="30" height="30" fill="#0d6efd" class="bi bi-emoji-expressionless" viewBox="0 0 16 16">
                                      <path d="M8 15A7 7 0 1 1 8 1a7 7 0 0 1 0 14m0 1A8 8 0 1 0 8 0a8 8 0 0 0 0 16"/>
                                      <path d="M4 10.5a.5.5 0 0 1 .5-.5h7a.5.5 0 0 1 0 1h-7a.5.5 0 0 1-.5-.5m0-4a.5.5 0 0 1 .5-.5h2a.5.5 0 0 1 0 1h-2a.5.5 0 0 1-.5-.5m5 0a.5.5 0 0 1 .5-.5h2a.5.5 0 0 1 0 1h-2a.5.5 0 0 1-.5-.5"/>
                                    </svg>
                                </span> 

                                <span style="font-size: 40px; margin: 0 6px;"><svg xmlns="http://www.w3.org/2000/svg" width="30" height="30" fill="#0d6efd" class="bi bi-emoji-smile" viewBox="0 0 16 16">
                                      <path d="M8 15A7 7 0 1 1 8 1a7 7 0 0 1 0 14m0 1A8 8 0 1 0 8 0a8 8 0 0 0 0 16"/>
                                      <path d="M4.285 9.567a.5.5 0 0 1 .683.183A3.5 3.5 0 0 0 8 11.5a3.5 3.5 0 0 0 3.032-1.75.5.5 0 1 1 .866.5A4.5 4.5 0 0 1 8 12.5a4.5 4.5 0 0 1-3.898-2.25.5.5 0 0 1 .183-.683M7 6.5C7 7.328 6.552 8 6 8s-1-.672-1-1.5S5.448 5 6 5s1 .672 1 1.5m4 0c0 .828-.448 1.5-1 1.5s-1-.672-1-1.5S9.448 5 10 5s1 .672 1 1.5"/>
                                    </svg>
                                </span>  

                                <span style="font-size: 40px; margin: 0 6px;"><svg xmlns="http://www.w3.org/2000/svg" width="30" height="30" fill="#0d6efd" class="bi bi-emoji-heart-eyes" viewBox="0 0 16 16">
                                      <path d="M8 15A7 7 0 1 1 8 1a7 7 0 0 1 0 14m0 1A8 8 0 1 0 8 0a8 8 0 0 0 0 16"/>
                                      <path d="M11.315 10.014a.5.5 0 0 1 .548.736A4.5 4.5 0 0 1 7.965 13a4.5 4.5 0 0 1-3.898-2.25.5.5 0 0 1 .548-.736h.005l.017.005.067.015.252.055c.215.046.515.108.857.169.693.124 1.522.242 2.152.242s1.46-.118 2.152-.242a27 27 0 0 0 1.109-.224l.067-.015.017-.004.005-.002zM4.756 4.566c.763-1.424 4.02-.12.952 3.434-4.496-1.596-2.35-4.298-.952-3.434m6.488 0c1.398-.864 3.544 1.838-.952 3.434-3.067-3.554.19-4.858.952-3.434"/>
                                    </svg>
                                </span> 

                        </div>

                        <h6 class="mt-2 text-capitalize">your feedback helps us improve <br /><small>scan QR code and rate your experience</small></h6>

                        <h5>
                            <asp:Label ID="lblemplname" runat="server"></asp:Label>
                        </h5>

                        <div class="d-flex justify-content-center">
                                <img id="qrImage" class="img-fluid" style="width: 170px; height: 170px;" alt="QR Code" runat="server">
                        </div>
                        </div>

                    </div>



                </div>
                <div class="modal-footer">
                           <a id="qrLink" runat="server" class="btn btn-primary" target="_blank">Feedback Form</a>
                           <a class="btn btn-primary" runat="server" onclick="downloadQRCardJPG()">Download</a>
                </div>
            </div>
        </div>
    </div>


       <script>
           document.addEventListener("DOMContentLoaded", function () {
               document.querySelectorAll(".stars").forEach(container => {
                   let rating = parseFloat(container.getAttribute("data-rating")) || 0;
                   let starsHTML = "";
                   let starColor = "gray";

                   // Assign star color based on rating
                   if (rating <= 2) {
                       starColor = "red";
                   }
                   else if (rating < 3.5) {
                       starColor = "#FFA500";
                   }
                   else if (rating < 4.5) {
                       starColor = "gold";
                   }
                   else {
                       starColor = "green";
                   }

                   // Create the stars based on rating
                   for (let i = 1; i <= 5; i++) {
                       if (i <= Math.floor(rating)) {
                           starsHTML += `<span class="fa fa-star" style="font-size: 16px; color : ${starColor}"></span>`;
                       }
                       else if (i - rating < 1 && i - rating >= 0.5) {
                           starsHTML += `<span class="fa fa-star-half-alt" style="font-size: 16px; color : ${starColor}"></span>`;
                       }
                       else {
                           starsHTML += `<span class="fa fa-star text-muted" style="font-size: 16px; color : ${starColor}"></span>`;
                       }
                   }
                   container.innerHTML = starsHTML;
               });
           });
       </script>

 <script src="https://cdnjs.cloudflare.com/ajax/libs/html2canvas/1.4.1/html2canvas.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf/2.5.1/jspdf.umd.min.js"></script>

<script>
    function downloadQRCardJPG() {
        html2canvas(document.querySelector("#qrCard"), { scale: 3 }).then(canvas => {
            let link = document.createElement("a");
            link.href = canvas.toDataURL("image/jpeg", 1.0); // 1.0 for highest quality
            link.download = "Employee_QR_Card.jpg";
            link.click();
        });
    }
</script>


</asp:Content>
