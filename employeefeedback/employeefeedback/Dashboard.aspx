<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/HeaderFooter.Master" CodeBehind="Dashboard.aspx.cs" Inherits="employeefeedback.Dashboard" %>


    <asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server"> 

        <style>
    .gridviewresp{
        max-height: 400px;
        overflow-y: auto;
    }

    @media (max-width: 768px) {  /* Mobile devices */
        .gridviewresp {
            max-height: 600px; /* Increased height for mobile */
        }
    }
</style>
          
    <script>
        document.addEventListener("DOMContentLoaded", function () {
            var searchBox = document.getElementById("<%= txtSearch.ClientID %>");

        searchBox.addEventListener("keyup", function (event) {
            var searchText = searchBox.value.trim();

            if (event.keyCode === 8 && searchText.length === 0) {  // Backspace Key (8)
                setTimeout(function () {
                    document.getElementById("<%= btnSearch.ClientID %>").click();
                }, 50); // Small delay to ensure value is empty
            }
        });

        Sys.WebForms.PageRequestManager.getInstance().add_endRequest(function () {
            var updatedSearchBox = document.getElementById("<%= txtSearch.ClientID %>");
            updatedSearchBox.addEventListener("keyup", function (event) {
                var searchText = updatedSearchBox.value.trim();

                if (event.keyCode === 8 && searchText.length === 0) {
                    setTimeout(function () {
                        document.getElementById("<%= btnSearch.ClientID %>").click();
                    }, 50);
                }
            });
        });
    });
    </script>

        
         
        
         <asp:ScriptManager ID="ScriptManager1" runat="server" EnablePartialRendering="true">
           
             </asp:ScriptManager>

        <asp:UpdatePanel ID="UpdatePanel1" runat="server">
            <ContentTemplate>

           <div class=" bg-light">
                            <div class="mt-5 p-1 pt-3">
    <div class="row align-items-center">
        <div class="col-12 col-md-8">
            <h3 class="text-uppercase">Employees Feedback</h3>
        </div>

        <div class="col-12 col-md-4 d-flex justify-content-md-end align-items-center">


            <div class=" me-2 d-inline-block">
                    <asp:LinkButton ID="btnDownloadExcel" runat="server" OnClick="btnDownloadExcel_Click" CssClass="me-2 d-inline-block" data-bs-toggle="tooltip" data-bs-placement="left" title="Download Data">
                        <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" fill="black" class="bi bi-download" viewBox="0 0 16 16">
                            <path d="M.5 9.9a.5.5 0 0 1 .5.5v2.5a1 1 0 0 0 1 1h12a1 1 0 0 0 1-1v-2.5a.5.5 0 0 1 1 0v2.5a2 2 0 0 1-2 2H2a2 2 0 0 1-2-2v-2.5a.5.5 0 0 1 .5-.5"/>
                            <path d="M7.646 11.854a.5.5 0 0 0 .708 0l3-3a.5.5 0 0 0-.708-.708L8.5 10.293V1.5a.5.5 0 0 0-1 0v8.793L5.354 8.146a.5.5 0 1 0-.708.708z"/>
                        </svg>
                    </asp:LinkButton>
                </div>
        

           
            <div class="input-group">
                   
                <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control form-control-sm" 
                    placeholder="Search" onkeyup="searchEmployee()" OnTextChange="txtSearch_TextChanged"/>
                <asp:Button ID="btnSearch" runat="server" CssClass="btn btn-outline-primary btn-sm" 
                    Text="Search" OnClick="btnSearch_Click" />
            
            </div>
  
        </div>
    </div>
</div>

           
               <div class="p-1">
               <div class="table-responsive gridviewresp ">
            <asp:GridView ID="gvDashboard" runat="server" AutoGenerateColumns="False" CssClass="table table-bordered border-primary table-striped"  DataKeyNames="EmployeeID,AverageRating,TotalFeedback" >
                <Columns>

                     <asp:TemplateField HeaderText="SL No">
                         <ItemTemplate>
                             <%# Container.DataItemIndex + 1 %>
                         </ItemTemplate>
                         <HeaderStyle CssClass="table-primary text-center"/>
                         <ItemStyle CssClass="text-center" />
                     </asp:TemplateField>

                    <asp:BoundField DataField="EmployeeID" HeaderText="Employee ID" >
                    <HeaderStyle CssClass="table-primary " />
                    <ItemStyle Font-Bold="False" />
                    </asp:BoundField>

                           <asp:HyperLinkField DataTextField="Name" DataNavigateUrlFields="EmployeeID"  DataNavigateUrlFormatString="EmployeeFeedbackDetails.aspx?empId={0}" HeaderText="Employee Name" ControlStyle-CssClass="link-offset-2 link-offset-3-hover link-underline link-underline-opacity-0 link-underline-opacity-75-hover" >
                        <ControlStyle CssClass="link-offset-2 link-offset-3-hover link-underline link-underline-opacity-0 link-underline-opacity-75-hover text-capitalize" Font-Bold="False" Font-Italic="False" ForeColor="Black"></ControlStyle>
                    <HeaderStyle CssClass="table-primary" />
                    </asp:HyperLinkField>

                    <asp:BoundField DataField="RoleName" HeaderText="Role" >
                    <HeaderStyle CssClass="table-primary" />
                    </asp:BoundField>

                        <asp:BoundField DataField="Status" HeaderText="Status" >
                        <HeaderStyle CssClass="table-primary" />
                        </asp:BoundField>

                      <asp:BoundField DataField="Duration" HeaderText="Duration" >
                         <HeaderStyle CssClass="table-primary" />
                       </asp:BoundField>


                    <asp:TemplateField HeaderText="Rating">
                        <HeaderStyle CssClass="table-primary" />
                    <ItemTemplate>      
                        <div class="star-rating">
                            <span class="stars" data-rating='<%# Eval("AverageRating") %>'></span>
                            [<%# Eval("AverageRating") %>/<%# Eval("TotalFeedback") %>]
                        </div>
                    </ItemTemplate>
                    </asp:TemplateField>

                </Columns>
            </asp:GridView>
                   </div>
                 
                   </div>      
         
       </div>

       </ContentTemplate>
      <Triggers>

        <asp:PostBackTrigger ControlID="btnDownloadExcel" />
    </Triggers>
  </asp:UpdatePanel>

    
 
    <script>
        function initializeStars() {
            document.querySelectorAll(".stars").forEach(container => {
                let rating = parseFloat(container.getAttribute("data-rating")) || 0;
                let starsHTML = "";
                let starColor = "gray";

                if (rating <= 2) {
                    starColor = "red";
                } else if (rating < 3.5) {
                    starColor = "#FFA500";
                } else if (rating < 4.5) {
                    starColor = "gold";
                } else {
                    starColor = "green";
                }

                for (let i = 1; i <= 5; i++) {
                    if (i <= Math.floor(rating)) {
                        starsHTML += `<span class="fa fa-star" style="font-size: 16px; color: ${starColor}"></span>`;
                    } else if (i - rating < 1 && i - rating >= 0.5 || i - rating <= 0.5) {
                        starsHTML += `<span class="fa fa-star-half-alt" style="font-size: 16px; color: ${starColor}"></span>`;
                    } else {
                        starsHTML += `<span class="fa fa-star text-muted" style="font-size: 16px; color: ${starColor}"></span>`;
                    }
                }
                container.innerHTML = starsHTML;
            });
        }

        document.addEventListener("DOMContentLoaded", initializeStars);

        Sys.WebForms.PageRequestManager.getInstance().add_endRequest(function () {
            initializeStars();
        });
    </script>

   
        </asp:Content>
