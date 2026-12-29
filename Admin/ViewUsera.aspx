<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminMasterPage.master" AutoEventWireup="true" CodeFile="ViewUsera.aspx.cs" Inherits="Admin_ViewUsera" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <style>
        .btnSucess {
            padding:8px;
            background-color:green;
            border-radius:5px;
            text-decoration:none;

        }
          .btndanger {
            padding:8px;
            background-color:red;
            border-radius:5px;
            text-decoration:none;
        }
    </style>
    <form runat="server">
     <div class="container">
        <div class="row">
               <div class="col-lg-2"></div>
            <div class="col-lg-8">

                  <section class="section-hero overlay inner-page bg-image" style="background-image: url('images/hero_1.jpg');" id="home-section">
      <div class="container">
        <div class="row">
          <div class="col-md-7" >
            <h1 class=" font-weight-bold" style="color:blue">Manage Users</h1>
            <div class="custom-breadcrumbs">
             
            </div>
          </div>
        </div>
      </div>
    </section>

    <section class="site-section" id="next-section">
      <div class="container">
        <div class="row">
          
            <asp:DataList ID="DataList1" CssClass="table table-responsive" runat="server" RepeatColumns="2" RepeatDirection="Horizontal"  OnDeleteCommand="DataList1_DeleteCommand" OnItemDataBound="DataList1_ItemDataBound" OnUpdateCommand="DataList1_UpdateCommand">
                <ItemTemplate>
                    <table class="table table-hoverable" style="box-shadow: 5px 5px 10px inset;border-radius:20px;border:none">
                        <tr>
                            <td style="text-align:center" >
                                FullName
                            </td>
                            <td style="text-align:center">
                                <asp:Label ID="Label1" runat="server" Text='<%# bind("Name") %>' required=""></asp:Label>
                            </td>
                            <td rowspan="4">
                                <img src="images/person.png" style="height:110px;width:90px" />
                            </td>
                        </tr>
                        <tr>
                            <td style="text-align:center">Email</td>
                            <td style="text-align:center">
                                <asp:Label ID="Label2" runat="server" Text='<%# bind("email") %>' required=""></asp:Label>
                            </td>
                        </tr>
                        <tr>
                            <td style="text-align:center">Contact</td>
                            <td style="text-align:center">
                                <asp:Label ID="Label3" runat="server" Text='<%# bind("contact") %>'  required=""></asp:Label>
                            </td>
                        </tr>
                        <tr>
                            <td style="text-align:center">Address</td>
                            <td style="text-align:center">
                                <asp:Label ID="Label4" runat="server" Text='<%# bind("address") %>' required=""></asp:Label>
                            </td>
                        
                        

                            <td colspan="2" style="text-align:center">
                                <%--<asp:LinkButton ID="LinkButton1" runat="server" CssClass="btn btn-sm btn-danger btn-block" CommandArgument='<%# bind("username") %>' CommandName="view">View Details</asp:LinkButton>--%>
                                <asp:Label ID="Label7" runat="server" Visible="false" Text='<%# bind("st") %>'></asp:Label>
                            </td>
                        </tr>
                        <tr>
                            <td colspan="2" style="text-align:center">
                                <asp:LinkButton ID="LinkButton2" runat="server" CssClass="btnSucess" CommandName="update" ForeColor="white" Font-Bold="true" >Accept</asp:LinkButton>
                                <asp:LinkButton ID="LinkButton3" runat="server" CssClass="btndanger" CommandName="delete" ForeColor="white" Font-Bold="false">Deny</asp:LinkButton>
                            </td>
                        </tr>
                    </table>
                </ItemTemplate>
            </asp:DataList>
        </div>
      </div>
    </section>

    
             
            </div>
               <div class="col-lg-2"></div>
        </div> 
         </div></form>
</asp:Content>

