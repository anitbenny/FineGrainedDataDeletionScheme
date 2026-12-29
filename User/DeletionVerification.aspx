<%@ Page Title="" Language="C#" MasterPageFile="~/User/AdminMasterPage.master" AutoEventWireup="true" CodeFile="DeletionVerification.aspx.cs" Inherits="User_DeletionVerification" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

      <style>  
     .spinner {  
    border: 3px solid rgba(255, 255, 255, 0.3); /* Adjust outer color */  
    border-radius: 50%;  
    border-top: 3px solid #3498db; /* Adjust loading color */  
    width: 10px; /* Size of the spinner */  
    height: 10px; /* Size of the spinner */  
    animation: spin 1s linear infinite;  
    margin: 0 auto; /* Center the spinner */  
}  
@keyframes spin {  
    0% { transform: rotate(0deg); }  
    100% { transform: rotate(360deg); }  
} 
    </style>  

    <div class="mdc-layout-grid__cell stretch-card mdc-layout-grid__cell--span-12">  
        <div class="mdc-card table-responsive">  
            <div class="table-heading px-2 px-1 border-bottom">  
                <h1 class="mdc-card__title mdc-card__title--large">Verification Result</h1>  
            </div>  

            <table class="table">  
                <thead>  
                    <tr>  
                        <th style="text-align:center">Id</th>  
                        <th style="text-align:center">FileName</th>  
                        <th style="text-align:center">Block Name</th>  
                        <th style="text-align:center">Result</th>  
                    </tr>  
                </thead>  
                <tbody>  
                    <asp:DataList ID="DataList2" runat="server" CssClass="table">  
                        <ItemTemplate>  
                            <tr style="text-align:center; ">  
                                <td style="text-align:center; border-top-color:white" ><asp:Label ID="Label1" runat="server"></asp:Label></td>  
                                <td style="text-align:center; border-top-color:white"><asp:Label ID="Label2" runat="server" Text='<%#Bind("fname") %>'></asp:Label></td>  
                                <td style="text-align:center; border-top-color:white"><asp:Label ID="Label3" runat="server" Text='<%#Bind("blkname") %>'></asp:Label>

                                    <asp:Label ID="Label5" runat="server" Text='<%#Bind("op_type") %>'></asp:Label>
                                </td>  
                               <td style="text-align:center;">  
    <asp:Label ID="Label4" runat="server" Text='<%#Bind("st") %>' Visible="false"></asp:Label> 
                                   <asp:Panel ID="Panel1" runat="server"> 
                                            <div class="mdc-button" data-mdc-auto-init="MDCRipple">  
                                                <i class="mdi mdi-close text-red"></i>  
                                            </div> 
                                   </asp:Panel>
         <asp:Panel ID="Panel2" runat="server">
                      <div class="mdc-button" data-mdc-auto-init="MDCRipple">  
                        <i class="mdi mdi-check text-green"></i>  
             </div>  

      </asp:Panel> 
                                      <asp:Panel ID="Panel3" runat="server"> 
 <div style="display:inline">  <div class="spinner" ></div>Waiting  </div>
                                          </asp:Panel>
</td>  
                            </tr>  
                        </ItemTemplate>  
                    </asp:DataList>  
                </tbody>  
            </table>  
        </div>  
    </div>  






    <br />
    <div class="mdc-layout-grid__cell stretch-card mdc-layout-grid__cell--span-12">  
        <div class="mdc-card table-responsive">  
            <div class="table-heading px-2 px-1 border-bottom">  
                <h1 class="mdc-card__title mdc-card__title--large">Aborted File Verification Result</h1>  
            </div>  

            <table class="table">  
                <thead>  
                    <tr>  
                         
                        <th style="text-align:center">FileName</th>  
                        <th style="text-align:center">Block Name</th>  
                        <th style="text-align:center">Result</th>  
                    </tr>  
                </thead>  
                <tbody>  
                    <asp:DataList ID="DataList1" runat="server" CssClass="table">  
                        <ItemTemplate>  
                            <tr style="text-align:center; ">  
                                <td style="text-align:center; border-top-color:white" ><asp:Label ID="Label1" runat="server"></asp:Label></td>  
                                <td style="text-align:center; border-top-color:white"><asp:Label ID="Label2" runat="server" Text='<%#Bind("fname") %>'></asp:Label></td>  
                                <td style="text-align:center; border-top-color:white"><asp:Label ID="Label3" runat="server" Text='<%#Bind("blkname") %>'></asp:Label>

                                    <asp:Label ID="Label5" runat="server" Text='<%#Bind("op_type") %>'></asp:Label>
                                </td>  
                               <td style="text-align:center;">  
    <asp:Label ID="Label4" runat="server" Text='<%#Bind("st") %>' Visible="false"></asp:Label> 
                                   <asp:Panel ID="Panel1" runat="server"> 
                                            <div class="mdc-button" data-mdc-auto-init="MDCRipple">  
                                              Unable To verify..please contact your Admin
                                            </div> 
                                   </asp:Panel>
         <asp:Panel ID="Panel2" runat="server">
                      <div class="mdc-button" data-mdc-auto-init="MDCRipple">  
                        Verification Success..Please Try to Delete Agin
             </div>  

      </asp:Panel> 
                                      <asp:Panel ID="Panel3" runat="server"> 
 <div style="display:inline">  <div class="spinner" ></div>Verification Waiting  </div>
                                          </asp:Panel>
</td>  
                            </tr>  
                        </ItemTemplate>  
                    </asp:DataList>  
                </tbody>  
            </table>  
        </div>  
    </div>
</asp:Content>

