<%@ Page Title="" Language="C#" MasterPageFile="~/User/AdminMasterPage.master" AutoEventWireup="true" CodeFile="DownloadFiles.aspx.cs" Inherits="User_DownloadFiles" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <style type="text/css" >
        .link:hover {
            text-decoration:none;
        }
          .link  {
          color:darkblue;
        }
    </style>
    <link href="../Content/bootstrap.min.css" rel="stylesheet" />
    <form id="Form1" runat="server">
        
         <div class="row">
             <div class="col-lg-1 " ></div>
            <div class="col-lg-10" style="border-radius:8px;text-align:center;background-color:lightcyan;box-shadow:4px 4px 8px inset;">
               
                <h5 style="color:darkblue;font-weight:bolder">DOWNLOAD MY  FILES</h5>


            </div>
              <div class="col-lg-1 " ></div>
        </div>
        <br />
            <div class="row">

                <asp:DataList ID="DataList1" runat="server" RepeatColumns="4"  RepeatDirection="Horizontal"   CssClass="table " OnUpdateCommand="DataList1_UpdateCommand" >
                    <ItemTemplate>
                        <table class="table ">
                            <tr>
                                <td style="text-align:center">
                                    <img  src="images/folder.jpg" height="80px"  width="100px"/>
                                      <asp:Label ID="Label1" runat="server" Text='<%# Bind("fileid") %>' Visible="false">  </asp:Label>
                                    <br />
                                   
                                        <asp:LinkButton ID="LinkButton1" runat="server" CommandName="update" CssClass="link">
                                            <asp:Label ID="Label2" runat="server"  Text='<%# Bind("filename") %>'  Font-Underline="false">  </asp:Label>&nbsp;&nbsp;&nbsp;&nbsp;
                                                 <img  src="images/dwnld.png" height="20px"  width="20px"/>

                                        </asp:LinkButton> 
                                    <br />
                                   
                                </td>
                            </tr>
                           
                        </table>
                    </ItemTemplate>


                </asp:DataList>


            </div>
 
        

        </form>
</asp:Content>

