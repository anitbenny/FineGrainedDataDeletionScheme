<%@ Page Language="VB" AutoEventWireup="false" CodeFile="Home.aspx.vb" Inherits="Auditor_assets_Home" %>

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
    <nav id="scrollspy" class="navbar page-navbar navbar-light navbar-expand-md fixed-top" data-spy="affix" data-offset-top="20" style="background-color:darkblue;color:white">
        <div class="container">
            <a class="navbar-brand" href="#"><strong class="text-primary" style="font-family:Algerian;font-size:xx-large">SMART WIPE</strong> <span class="text-dark"></span></a>
            <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarSupportedContent" aria-controls="navbarSupportedContent" aria-expanded="false" aria-label="Toggle navigation">
                <span class="navbar-toggler-icon"></span>
            </button>

            <div class="collapse navbar-collapse" id="navbarSupportedContent">
                <ul class="navbar-nav ml-auto">
                    <li class="nav-item" style="margin-left:15px">
                        <a class="nav-link  btn btn-primary" href="Home.aspx">Home</a>
                    </li>
                       <li class="nav-item" style="margin-left:15px">
                        <a class="nav-link  " href="Verify.aspx">Verification</a>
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
    <header id="home">
    
</header>
    <!-- Importance of Data Deletion Verification Section -->
<section id="importance" class="py-5" style="background-color: #f8f9fa;"  >
    <div class="container" style="background-color:black;color:white;padding:40px">
        <div class="row align-items-center">
            <!-- Image Section -->
            <div class="col-md-6">
                 <video  width="100%" style="border: 1px solid #000; border-radius: 5px;"  autoplay muted loop  >
                    <source src="assets/vodeo.mp4" type="video/mp4">
                    <!-- Add fallback text for unsupported browsers -->
                    Your browser does not support the video tag.
                </video>
            </div>
            <!-- Content Section -->
            <div class="col-md-6">
                <h2 class="text-primary mb-4">Why Data Deletion Verification Matters</h2>
                <p class="text-muted " style="text-align:center">
                    Data deletion verification ensures sensitive information is permanently erased, protecting privacy and meeting compliance requirements. With threats like data breaches and identity theft on the rise, verifying deletion is crucial for securing trust.
                </p>
                <p class="text-muted">
                    This process involves advanced techniques, including cryptographic tools and independent audits, to confirm that data is completely removed and unrecoverable. Organizations benefit from enhanced accountability and reduced risks.
                </p>
                <a href="Verify.aspx" class="btn btn-primary mt-3">VERIFY</a>
            </div>
        </div>
    </div>
</section>

    <!-- core  -->
    <script src="assets/vendors/jquery/jquery-3.4.1.js"></script>
    <script src="assets/vendors/bootstrap/bootstrap.bundle.js"></script>

    <!-- bootstrap affix -->
    <script src="assets/vendors/bootstrap/bootstrap.affix.js"></script>

    <!-- Creative Design js -->
    <script src="assets/js/creative-design.js"></script>

</body>
</html>

 