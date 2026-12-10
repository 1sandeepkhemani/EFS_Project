<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/HeaderFooter.Master" CodeBehind="EmployeeDashboard.aspx.cs" Inherits="employeefeedback.EmployeeDashboard" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
 
     <asp:ScriptManager ID="ScriptManager1" runat="server" EnablePageMethods="true"></asp:ScriptManager>


    <div class="bg-light">
        <div class="mt-5 p-1 pt-3">
            <div class="row">
                <div class="col-12">
                    <h3 class="text-uppercase text-center">Dashboard</h3>
                </div>
            </div>
        </div>
        <br />
        <div class="p-1">
            <div class="container">
                <div class="row justify-content-center text-center">
                          <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                        <ContentTemplate>
                    <asp:Repeater ID="rptDashboard" runat="server">
                        <ItemTemplate>
                            <div class="row mb-3" >
                                <!-- Left Section: Profile and Rating Box -->
                                <div class="col-md-4 text-center mt-2">
                                    <div class="card">
                                    <div class="card-body">
                                    <img src='<%# Eval("Photo") %>' class="img-thumbnail rounded-circle" style="width: 150px; height: 150px; object-fit:fill;" />
                         
                                        <h5 class="mt-2">
                                        <asp:HyperLink ID="hlName" runat="server" NavigateUrl='<%# "Profile.aspx" %>' CssClass="text-decoration-none text-capitalize" ForeColor="Black">
                                            <%# Eval("Name") %>
                                        </asp:HyperLink>
                                    </h5>
                                    <p class="text-muted"><%# Eval("RoleName") %></p>

                                    <!-- Rating Box (Stars) with Primary Border -->
                                    <div class="rating-box" >
                                    <asp:HyperLink ID="HyperLink1" runat="server" NavigateUrl='<%# "EmployeeFeedbackDetails.aspx?empId=" + Eval("EmployeeID") %>' CssClass="text-decoration-none"  data-bs-toggle="tooltip" data-bs-placement="bottom" title="View Feedback Details">
                                       
                                        <p class="text-muted" style="font-size:medium; color: black;">
                                             <span class="stars" data-rating='<%# Eval("AverageRating") %>'></span>
                                            [<%# Eval("AverageRating", "{0:N2}") %>/<%# Eval("TotalFeedback") %>]</p>
                                    </asp:HyperLink>
                                    </div>
                                        </div>
                                        </div>

                                </div>

                                <!-- Right Section: Feedback Chart -->
                                <div class="col-md-8 mt-2" >
                                    <!-- Feedback Chart -->
                                    <div class="card">
                                        <div class="card-body">
                                            <canvas id="feedbackChart" class="mt-4 h-25 w-100"></canvas>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                            </ContentTemplate>
                              </asp:UpdatePanel>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
   <script>
       function renderChart(labels, feedbackCounts, avgRatings, ratingDetails, empId) {

           const ctx = document.getElementById("feedbackChart").getContext("2d");
           const chart = new Chart(ctx, {
               type: 'line',
               data: {
                   labels: labels,
                   datasets: [{
                       label: 'Total Feedback',
                       data: feedbackCounts, // Use feedbackCounts instead of avgRatings
                       backgroundColor: "rgba(0, 123, 255, 0.2)",
                       borderColor: "rgba(0, 123, 255, 1)",
                       lineTension: 0.4,
                       fill: true,
                       borderWidth: 2,
                       pointRadius: 5,
                       pointHoverRadius: 8
                   }]
               },
               options: {
                   responsive: true,
                   onClick: function (evt, activeElements) {
                       if (activeElements.length > 0) {
                           const index = activeElements[0].index;
                           const selectedDate = labels[index];
                           const details = ratingDetails[selectedDate] || [];
                           const avg = avgRatings[index]; // still used for modal
                           showRatingsForDate(selectedDate, details, avg, empId);
                       }
                   },
                   plugins: {
                       tooltip: {
                           callbacks: {
                               label: function (tooltipItem) {
                                   const index = tooltipItem.dataIndex;
                                   const selectedDate = labels[index];
                                   const ratings = ratingDetails[selectedDate];
                                   return `Total Feedback: ${ratings.length}`;
                               }
                           }
                       }
                   },
                   scales: {
                       x: {
                           title: {
                               display: true,
                               text: 'Date'
                           }
                       },
                       y: {
                           title: {
                               display: true,
                               text: 'Total Feedback'
                           },
                           beginAtZero: true
                       }
                   }
               }
           });
       }


       function showRatingsForDate(date, ratings, avgRating, empId) {
           if (!ratings || ratings.length === 0) {
               alert("No ratings available for " + date);
               return;
           }

           let ratingsList = ratings.map((item, index) => {
               let rating = parseFloat(item.Rating);
               let customerName = item.CustomerName || "Anonymous";

               let starsHTML = "";
               let starColor = "gray";

               if (rating <= 2) starColor = "red";
               else if (rating < 3.5) starColor = "#FFA500";
               else if (rating < 4.5) starColor = "gold";
               else starColor = "green";

               for (let i = 1; i <= 5; i++) {
                   if (i <= Math.floor(rating)) {
                       starsHTML += `<span class="fa fa-star" style="color:${starColor}; font-size: 16px;"></span>`;
                   } else if (i - rating < 1 && i - rating >= 0.5) {
                       starsHTML += `<span class="fa fa-star-half-alt" style="color:${starColor}; font-size: 16px;"></span>`;
                   } else {
                       starsHTML += `<span class="fa fa-star text-muted" style="font-size: 16px;"></span>`;
                   }
               }

               // return `<li class="list-group-item">${index + 1}. ${customerName} - ${starsHTML} [${rating}/5]</li>`;
                return `<tr>
                             <td>${index + 1}</td>
                             <td class="text-capitalize">${customerName}</td>
                             <td>${starsHTML} [${rating}/5]</td>
                            </tr>`;
           }).join("");

           let modalHtml = `
      <div class="modal fade" id="ratingModal" tabindex="-1" aria-hidden="true">
  <div class="modal-dialog modal-dialog-scrollable modal-lg">
    <div class="modal-content">
      <div class="modal-header">
        <h5 class="modal-title">Feedback for ${date}</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>
      <div class="modal-body">

        <!-- Scrollable Table Container -->
        <div class="table-responsive" style="max-height: 300px; overflow-y: auto;">
          <table class="table">
            <thead>
              <tr>
                <th scope="col">Sl No</th>
                <th scope="col">Customer Name</th>
                <th scope="col">Rating</th>
              </tr>
            </thead>
            <tbody>
              ${ratingsList}
            </tbody>
          </table>
        </div>

        <!-- Summary & Link -->
        <div class="d-flex justify-content-between align-items-center mt-3">
          <p class="mb-0">
            Average Rating: [${avgRating.toFixed(1)}/${ratings.length}]
          </p>
          <a href="EmployeeFeedbackDetails.aspx?empId=${empId}" 
             class="link-primary text-decoration-none fw-semibold">
            View more
          </a>
        </div>

      </div>
    </div>
  </div>
</div>`;

           document.body.insertAdjacentHTML("beforeend", modalHtml);
           const modal = new bootstrap.Modal(document.getElementById('ratingModal'));
           modal.show();

           document.getElementById('ratingModal').addEventListener('hidden.bs.modal', function () {
               this.remove();
           });
       }
   </script>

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

</asp:Content>