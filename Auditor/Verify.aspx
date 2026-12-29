<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Verify.aspx.cs" Inherits="Auditor_Verify" %>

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
    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CssClass="table table-striped" OnRowUpdating="GridView1_RowUpdating" OnSelectedIndexChanged="GridView1_SelectedIndexChanged">
        <Columns>
            <asp:BoundField DataField="username" HeaderText="User" />
            <asp:BoundField DataField="fname" HeaderText="FileName" />
                <asp:BoundField DataField="blkname" HeaderText="Block Name" />

            <asp:TemplateField>
                <ItemTemplate>
                    <asp:Label ID="Label1" runat="server" Text='<%# Bind("hashmsg") %>' Visible="False"></asp:Label>
                     <asp:Label ID="Label2" runat="server" Text='<%# Bind("vid") %>' Visible="False"></asp:Label>
                    <asp:Button ID="Button1" runat="server" Text="Verify"  CssClass="btn btn-primary" CommandName="update"/>
                </ItemTemplate>
            </asp:TemplateField>
        </Columns>

    </asp:GridView>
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
