<%@ Page Title="" Language="C#" MasterPageFile="~/User/AdminMasterPage.master" AutoEventWireup="true" CodeFile="DeleteMyFiles.aspx.cs" Inherits="User_DeleteMyFiles" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <style type="text/css" >
        .link:hover {
            text-decoration:none;
        }
        
    </style>
    <link href="../Content/bootstrap.min.css" rel="stylesheet" />
    <form id="Form1" runat="server">
         <div class="row">
             <div class="col-lg-1 " ></div>
            <div class="col-lg-10" style="border-radius:8px;text-align:center;background-color:lightcyan;box-shadow:4px 4px 8px inset;">
                <div class="col-lg-1 " ></div>
                <h5 style="color:darkblue;font-weight:bolder">DELETE MY FILES</h5>
               </div>
        </div>

        <br />
        <div class="row"style="width:100%">
                 <div class=""></div>
            <div class="col-lg-10">

                <asp:DataList ID="DataList1" runat="server" RepeatColumns="3"  RepeatDirection="Horizontal"   CssClass="table " BackColor="Transparent"  OnUpdateCommand="DataList1_UpdateCommand" >
                    <ItemTemplate>
                        <table class="table  ">
                            <tr>
                                <td style="text-align:center">
                                    
                                    <asp:LinkButton ID="LinkButton1" runat="server" CommandName="update"  CssClass="link">
                                    <img  src="images/folder.jpg" height="80px"  width="100px" style="color:transparent"/>
                                      <asp:Label ID="Label1" runat="server" Text='<%# Bind("fileid") %>' Visible="false">  </asp:Label>
                                    <br />
                                   
                                        <span style="text-decoration:none">
                                            <asp:Label ID="Label2" runat="server"  Text='<%# Bind("filename") %>'  Font-Underline="false" ForeColor="DarkBlue">  </asp:Label>
                                                   </span>

                                        </asp:LinkButton> 
                                      
                                    <br />
                                   
                                </td>
                            </tr>
                          
                        </table>
                    </ItemTemplate>


                </asp:DataList>

                <br />

                        <asp:Panel ID="Panel1" runat="server" Visible="false">
                    <img src="images/blue.png"  height="35px" width="30px"/>
                    <span style="text-transform:uppercase"> 
                <asp:Label ID="Label3" runat="server" Text="Label" ForeColor="Blue" Font-Size="Smaller" Font-Italic="True" Font-Bold="true" ></asp:Label>
                  </span>  <br />

                <asp:DataList ID="DataList2" runat="server"  RepeatDirection="Horizontal" RepeatColumns="5" CssClass="table ">
                     <ItemTemplate>
                        <table class="table  ">
                            <tr>
                                <td>
 
                                    <img  src="images/datafrag.jpg" height="80px"  width="110px"/>
                                      <asp:Label ID="Label1" runat="server" Text='<%# Bind("split_id") %>' Visible="false">  </asp:Label>
                                    <br />
                                   
                                        <span style="text-decoration:none">
                                            <asp:CheckBox ID="CheckBox1" runat="server"  BorderColor="Blue"/>
                                            <asp:Label ID="Label2" runat="server" ForeColor="DarkBlue" Font-Italic="true" Font-Bold="true"    Font-Size="small" >  </asp:Label>
                                                   </span>

                                    

                                    </td>

                            </tr>

                        </table>
                         </ItemTemplate>

                </asp:DataList>


                <table class="table">
                    <tr>
                        <td>
                            <asp:Button ID="Button1" runat="server" Text="Delete" BackColor="DarkBlue" ForeColor="White" Font-Bold="true" CssClass="form-control" OnClick="Button1_Click"/>

                        </td>
                        <td>
                              <asp:Button ID="Button2" runat="server" Text="Cancel"  BackColor="DarkBlue" ForeColor="White" Font-Bold="true" CssClass="form-control" OnClick="Button2_Click"/>
                        </td>
                    </tr>
                </table>


                </asp:Panel>
            </div>
               <div class="col-lg-1"></div>


        </div>







        </form>
        <br /> <br />
</asp:Content>

