<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminMasterPage.master" AutoEventWireup="true" CodeFile="ViewFiles.aspx.cs" Inherits="Admin_ViewFiles" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <link href="../css/bootstrap.min.css" rel="stylesheet" />
    <form runat="server">
    <div class="flex-row">
        <div class="col-lg-1"> </div>
        <div class="col-lg-10">

            <asp:DropDownList ID="DropDownList1" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="DropDownList1_SelectedIndexChanged"></asp:DropDownList>

        </div>

        <asp:Panel ID="Panel1" runat="server" HorizontalAlign="Center" Visible="false">
            <br />
        
              <div class="offset-3 col-lg-5">
                  <h4>FileOwner</h4>
                  <center>
            <table class="table" style="-ms-flex-align:center" >
                <tr>
                    <td colspan="2" style="text-align:center"> <img src="images/person.png"  height="30px" width="30px"/>
                        <br />
                        <asp:Label ID="Label1" runat="server" Text=" " ForeColor="blue"></asp:Label>
                    </td>
                </tr>

                <tr>
                    <td style="text-align:right;height:20px;width:170px">
                        <span class="mdi mdi-mail-ru" title="Email"></span>
                        </td>
                    <td style="text-align:left" >
                        <asp:Label ID="Label2" runat="server" Text="Label"></asp:Label>
                    </td>
                </tr>
                  <tr>
                    <td style="text-align:right;height:20px;width:170px">
                        <span class=" mdi mdi-phone-hangup" title="phone"></span>
                        </td>
                      <td style="text-align:left">
                        <asp:Label ID="Label3" runat="server" Text="Label"></asp:Label>
                    </td>
                </tr>
                  <tr>
                    <td style="text-align:right;height:20px;width:170px">
                               
                        <span class="mdi mdi-home" title="Address"></span>
                        </td>
                      <td style="text-align:left">
                              <asp:Label ID="Label4" runat="server" Text="Label"></asp:Label>
                    </td>
                </tr>
                 <tr>
                    <td style="text-align:right;height:20px;width:170px">
                                    
                        <span class="mdi mdi-chart-pie"  title="Available DataBlocks" ></span>
                        </td>
                     <td style="text-align:left">
                         <asp:Label ID="Label5" runat="server" Text="Label"></asp:Label>
                    </td>
                </tr>
            </table>
                      </center>
                  </div>
             
        </asp:Panel>
        <div class="col-lg-1"> </div>
    </div>
        </form>
</asp:Content>

