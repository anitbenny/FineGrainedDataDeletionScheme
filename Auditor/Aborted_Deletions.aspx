<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Aborted_Deletions.aspx.cs" Inherits="Auditor_Aborted_Deletions" %>

<!DOCTYPE html>

<!DOCTYPE html>
<html lang="en">
<head>
	<meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
    <meta name="description" content="Start your development with Creative Design landing page.">
    <meta name="author" content="Devcrud">
    <title>Creative Design | Free Bootstrap 4.3.x template</title>

    <!-- font icons -->
    <link rel="stylesheet" href="assets/vendors/themify-icons/css/themify-icons.css">

    <!-- Bootstrap + Creative Design main styles -->
	<link rel="stylesheet" href="assets/css/creative-design.css">

</head>
<body data-spy="scroll" data-target=".navbar" data-offset="40" id="home">
    
    <!-- Page Navbar -->
    <nav id="scrollspy" class="navbar page-navbar navbar-light navbar-expand-md fixed-top" data-spy="affix" data-offset-top="20" style="background-color:blue;color:white">
        <div class="container">
            <a class="navbar-brand" href="#"><strong class="text-primary">Fine Grained Data Deletion Scheme</strong> <span class="text-dark"></span></a>
            <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarSupportedContent" aria-controls="navbarSupportedContent" aria-expanded="false" aria-label="Toggle navigation">
                <span class="navbar-toggler-icon"></span>
            </button>

            <div class="collapse navbar-collapse" id="navbarSupportedContent">
              <ul class="navbar-nav ml-auto">
                    <li class="nav-item" style="margin-left:15px">
                        <a class="nav-link   " href="Home.aspx">Home</a>
                    </li>
                       <li class="nav-item" style="margin-left:15px">
                        <a class="nav-link  btn btn-primary" href="Verify.aspx">Verification</a>
                    </li>
                  <li class="nav-item" style="margin-left:15px">
                        <a class="nav-link  " href="Aborted_Deletions.aspx">Aborted Deletions</a>
                    </li>
                    
                    <li class="nav-item ml-md-4" style="margin-left:15px">
                        <a class="nav-link" href="../SignIn/Home.aspx">Logout</a>
                    </li>
                </ul>
            </div>
        </div>
    </nav><!-- End of Page Navbar -->   
    <br />  <br />  <br />  <br />

    <!-- Page Header -->
    <header id="home" class=" " >
        <div class="container">


            <div class="row">
                <div class="offset-1 col-lg-10">

                    <div class="header-content">
                        <h4>Deletion Verification Request</h4>
            <form runat="server">

                <asp:Panel ID="Panel1" runat="server">
                           <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CssClass="table table-striped" OnRowUpdating="GridView1_RowUpdating">
        <Columns>
            <asp:BoundField DataField="username" HeaderText="User" />
            <asp:BoundField DataField="fname" HeaderText="FileName" />
                <asp:BoundField DataField="blkname" HeaderText="Block Name" />

            <asp:TemplateField>
                <ItemTemplate>
                    <asp:Label ID="Label1" runat="server" Text='<%# Bind("hashmsg") %>' Visible="False"></asp:Label>
                     <asp:Label ID="Label2" runat="server" Text='<%# Bind("vid") %>' Visible="False"></asp:Label>
                    <asp:Button ID="Button1" runat="server" Text="Detailed Verification"  CssClass="btn btn-primary" CommandName="update"/>
                </ItemTemplate>
            </asp:TemplateField>
        </Columns>

    </asp:GridView>


                    </asp:Panel>


                <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

<!-- Panel 2: Initially visible -->
<asp:Panel ID="Panel2" runat="server" Visible="false">
    <asp:UpdatePanel ID="UpdatePanel1" runat="server">
        <ContentTemplate>
            <table class="table table-hover">
                <tr>
                    <td>
                        <img src="../User/images/dark_blue_folder.png" height="200px" width="250px" class="img img-thumbnail " />
                        <asp:Label ID="Label4" runat="server" Text="Label"></asp:Label>
                    </td>
                    <td>
                        FileName: <asp:Label ID="Label3" runat="server" Text="Label"></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td>Storage Verification</td>
                    <td>
                        <asp:Label ID="stlabl" runat="server" Text=" "></asp:Label>

                        <asp:Image ID="imgLoad1" runat="server" ImageUrl="../User/images/k.gif" Visible="true"  Height="40px" Width="40px"/>
                    </td>
                </tr>
                <tr>
                    <td>BitArray Analysis</td>
                    <td>
                        <asp:Label ID="bitlabl" runat="server" Text=" "></asp:Label>
                        <asp:Image ID="imgLoad2" runat="server" ImageUrl="../User/images/k.gif" Visible="true" Height="40px" Width="40px"/>
                    </td>
                </tr>
                <tr>
                    <td>Hash Checking</td>
                    <td>
                        <asp:Label ID="hashlabl" runat="server" Text=" "></asp:Label>
                        <asp:Image ID="imgLoad3" runat="server" ImageUrl="../User/images/k.gif" Visible="true" Height="40px" Width="40px"/>
                    </td>
                </tr>
                <tr>
                    <td>HashSum Checking</td>
                    <td>
                        <asp:Label ID="hashsumlabl" runat="server" Text=" "></asp:Label>
                        <asp:Image ID="imgLoad4" runat="server" ImageUrl="../User/images/k.gif" Visible="true" Height="40px" Width="40px" />
                    </td>
                </tr>
            </table>

            <!-- Timer for delayed update -->
            <asp:Timer ID="Timer1" runat="server" Interval="3000" OnTick="Timer1_Tick"></asp:Timer>
        </ContentTemplate>
    </asp:UpdatePanel>

    <!-- Loading Indicator -->
    <asp:UpdateProgress ID="UpdateProgress1" runat="server" AssociatedUpdatePanelID="UpdatePanel1">
        <ProgressTemplate>
            <div style="position: fixed; top: 50%; left: 50%; transform: translate(-50%, -50%); z-index: 1000;">
                
            </div>
        </ProgressTemplate>
    </asp:UpdateProgress>
</asp:Panel>

                </form>
           
        </div>


                </div>
            </div>
        </div>
      
              
    </header>
    <!-- core  -->
    <script src="assets/vendors/jquery/jquery-3.4.1.js"></script>
    <script src="assets/vendors/bootstrap/bootstrap.bundle.js"></script>

    <!-- bootstrap affix -->
    <script src="assets/vendors/bootstrap/bootstrap.affix.js"></script>

    <!-- Creative Design js -->
    <script src="assets/js/creative-design.js"></script>

</body>
</html>
