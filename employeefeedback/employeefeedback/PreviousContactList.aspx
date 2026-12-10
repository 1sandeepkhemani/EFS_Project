<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/HeaderFooter.Master" CodeBehind="PreviousContactList.aspx.cs" Inherits="employeefeedback.PreviousContactList" %>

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
             }, 100); // Small delay to ensure value is empty
         }
     });

     Sys.WebForms.PageRequestManager.getInstance().add_endRequest(function () {
         var updatedSearchBox = document.getElementById("<%= txtSearch.ClientID %>");
         updatedSearchBox.addEventListener("keyup", function (event) {
             var searchText = updatedSearchBox.value.trim();

             if (event.keyCode === 8 && searchText.length === 0) {
                 setTimeout(function () {
                     document.getElementById("<%= btnSearch.ClientID %>").click();
                 }, 100);
             }
         });
     });
     });
 </script>
 
  <script type="text/javascript" src="JavaScriptmain.js"></script>
 
  <asp:ScriptManager ID="ScriptManager1" runat="server" EnablePartialRendering="true">
    
      </asp:ScriptManager>

 <asp:UpdatePanel ID="UpdatePanel1" runat="server">
     <ContentTemplate>


      <div class=" bg-light ">
  <div class="mt-5 p-1 pt-3">
    <div class="row align-items-center">
        <div class="col-12 col-md-8">
            <h3 class="text-uppercase">Previous Contact List</h3>
        </div>
        <div class="col-12 col-md-4 d-flex justify-content-md-end align-items-center">
           

                    <div class=" me-2 d-inline-block">
                        <asp:LinkButton ID="btnDownloadExcel" runat="server" OnClick="btnDownloadExcel_Click" CssClass="me-2 d-inline-block" data-bs-toggle="tooltip" data-bs-placement="top" title="Download Data">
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
   
    <div class="table-responsive gridviewresp">
        <asp:GridView ID="gvContacts" runat="server" AutoGenerateColumns="False" CssClass="table table-bordered border-primary table-striped">
            <Columns>
                <asp:TemplateField HeaderText="SL No">
                    <ItemTemplate>
                        <%# Container.DataItemIndex + 1 %>
                    </ItemTemplate>
                    <HeaderStyle CssClass="table-primary text-center" />
                    <ItemStyle CssClass="text-center" />
                </asp:TemplateField>

                <asp:BoundField DataField="ContactID" HeaderText="ContactID" Visible="false" />

                <asp:BoundField DataField="Name" HeaderText="Name">
                    <HeaderStyle CssClass="table-primary" />
                    <ItemStyle Font-Bold="False" />
                </asp:BoundField>


                <asp:BoundField DataField="Mobile" HeaderText="Mobile No">
                    <HeaderStyle CssClass="table-primary" />
                </asp:BoundField>

                <asp:BoundField DataField="Email" HeaderText="Email">
                    <HeaderStyle CssClass="table-primary" />
                </asp:BoundField>

                   <asp:BoundField DataField="Comments" HeaderText="Comments">
                       <HeaderStyle CssClass="table-primary" />
                   </asp:BoundField>

                   <asp:BoundField DataField="Date" HeaderText="Date" DataFormatString="{0:dd-MM-yyyy hh:mm tt}">
                       <HeaderStyle CssClass="table-primary" />
                   </asp:BoundField>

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
  
</asp:Content>

