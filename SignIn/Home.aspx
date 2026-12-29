<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Home.aspx.cs" Inherits="SignIn_Home" %>

<!DOCTYPE html>

<html lang="zxx">

<head>
    <title>Smart Wipe</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <meta name="keywords" content="Revenue Responsive web template, Bootstrap Web Templates, Flat Web Templates, Android Compatible web template, 
	SmartPhone Compatible web template, free WebDesigns for Nokia, Samsung, LG, Sony Ericsson, Motorola web design" />
    <script>
        addEventListener("load", function () {
            setTimeout(hideURLbar, 0);
        }, false);

        function hideURLbar() {
            window.scrollTo(0, 1);
        }
    </script>
    <!-- Custom Theme files -->
    <link href="css/bootstrap.css" type="text/css" rel="stylesheet" media="all">
    <!-- gallery smoothbox -->
    <link rel="stylesheet" href="css/smoothbox.css" type='text/css' media="all" />
    <!-- team deoslide -->
    <link rel="stylesheet" href="css/jquery.desoslide.css">
    <link href="css/style.css" type="text/css" rel="stylesheet" media="all">
    <link href="css/font-awesome.css" rel="stylesheet">
    <!-- font-awesome icons -->
    <!-- //Custom Theme files -->
    <!-- web-fonts -->
    <link href="//fonts.googleapis.com/css?family=Source+Sans+Pro:200,200i,300,300i,400,400i,600,600i,700,700i,900,900i" rel="stylesheet">
    <!-- //web-fonts -->
</head>

<body>
    <form runat="server">
    <div class="top-nav">
        <!--nav top-->
        <div class="container">

            <div class="navbar-top">
                <div class="nav-top-left">
                    <ul>
                        <li>
                            <a href="#" class="log" data-toggle="modal" data-target="#myModal">Login</a>
                        </li>
                        <li>
                            <a href="#" class="log" data-toggle="modal" data-target="#myModal">register</a>
                        </li>
                    </ul>
                </div>
                <div class="nav-top-right">
                    <ul>
                        <li>
                            <i class="fa fa-phone" aria-hidden="true"></i> (+000) 009 455 4088</li>
                        <li>
                            <i class="fa fa-envelope-o list-icon" aria-hidden="true"></i>
                            <a href="mailto:info@example.com">info@example.com</a>
                        </li>
                    </ul>
                </div>
                <div class="clearfix"></div>
            </div>
        </div>
        <!-- nav-bottom -->
        <div class="inner-header">
            <nav class="navbar navbar-default">
                <div class="navbar-header">
                    <button type="button" class="navbar-toggle" data-toggle="collapse" data-target="#bs-example-navbar-collapse-1">
                        <span class="sr-only">Toggle navigation</span>
                        <span class="icon-bar"></span>
                        <span class="icon-bar"></span>
                        <span class="icon-bar"></span>
                    </button>
                    <h1>
                        <a href="IndexHome.aspx">
                           Smart Wipe</a>
                    </h1>
                </div>
              
                <div class="clearfix"> </div>
            </nav>
        </div>
    </div>
    <!--/nav ends here-->
    <!-- banner -->
    <div class="banner" style="background:url(images/homepic.jpg);background-size:100%">
       
        <div style="margin-left:-300px;width:80%">
        <div class="banner-text" style="opacity:0.8;border-radius:15px">
            <div id="top" class="callbacks_container" style="">
                <ul class="rslides" id="slider3">
                    <li>
                        <div class="banner-textagileinfo">
                            <h6>Welcome To Smart Wipe</h6>
                            <h3>For Your Personal And Professional  Needs.</h3>
                            
                        </div>
                    </li>
                    <li>
                        <div class="banner-textagileinfo">
                            <h6>the secure Storage portal</h6>
                            <h3>Ensuring a high level of security service.</h3>
                           
                        </div>
                    </li>
                    <li>
                        <div class="banner-textagileinfo">
                            <h6>Ideal for Personal uses</h6>
                            <h3>For Your Personal And Professional   Needs.</h3>
                           
                        </div>
                    </li>
                </ul>
            </div>
        </div>
            </div>

       
    </div>
    <!-- //banner -->
   
    <!-- contact -->
    <!-- copy right -->
    <p class="footer-class">© 2024 Smart Wipe. All Rights Reserved | Design by
        <a href="http://w3layouts.com/" target="_blank">W3layouts</a>
    </p>
    <!-- //copy right -->
    <!-- bootstrap-pop-up for login and register -->
    <div class="modal video-modal fade" id="myModal" tabindex="-1" role="dialog" aria-labelledby="myModal">
        <div class="modal-dialog" role="document">
            <div class="modal-content">
                <div class="modal-header">
                    Be a Member of Smart Wipe
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                        <span aria-hidden="true">&times;</span>
                    </button>
                </div>
                <section>
                    <div class="modal-body">
                        <div class="loginf_module">
                            <div class="module form-module">
                                <div class="toggle">
                                    <i class="fa fa-times fa-pencil"></i>
                                    <div class="tooltip">Click Me</div>
                                </div>
                                <div class="form">
                                    <h3>Login to your account</h3>
                                   
                                         <asp:TextBox ID="TextBox1"  runat="server" required="require" type="text" placeholder="User Name  or  email..."  >

                    </asp:TextBox>
                    <asp:TextBox ID="TextBox2"  runat="server" type="password" required="require" class="padding" placeholder="Password" ></asp:TextBox>
                  
                <asp:Button ID="Button1"  runat="server" Text="Login" OnClick="Button1_Click" CausesValidation="false"  />
               
			
                                   
                                   
                                </div>
                                <div class="form">
                                    <h3>Create a new account</h3>
                                    <table class="table table-hover"><tr>
                                        <th> <asp:TextBox ID="TextBox3" runat="server" type="text"  placeholder="FullName"  ></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ErrorMessage="**Required" ForeColor="Red" ControlToValidate="TextBox3"></asp:RequiredFieldValidator>
<asp:RegularExpressionValidator 
    ID="RegularExpressionValidator1" 
    runat="server" 
    ErrorMessage="**Only letters and spaces allowed in Name" 
    ForeColor="red" 
    ControlToValidate="TextBox3" 
    ValidationExpression="^[A-Za-z ]+$">
</asp:RegularExpressionValidator>
</th>
                                           </tr>
                                 
                                        <tr>
                                        <th> <asp:TextBox ID="TextBox4" runat="server" type="text"  CssClass="form-control" placeholder="email" TextMode="Email" ></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ErrorMessage="**Required" ForeColor="Red" ControlToValidate="TextBox4"></asp:RequiredFieldValidator>
</th>
                                            <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server" ErrorMessage="**invalid email" ForeColor="red" ControlToValidate="TextBox4" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"></asp:RegularExpressionValidator>
                                           </tr>
                                        <tr>
                                        <th> <asp:TextBox ID="TextBox5" runat="server" type="text"  CssClass="form-control" placeholder="contact" TextMode="SingleLine"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ErrorMessage="**Required" ForeColor="Red" ControlToValidate="TextBox5"></asp:RequiredFieldValidator>
</th>                                            <asp:RegularExpressionValidator ID="RegularExpressionValidator3" runat="server" ErrorMessage="**invalid contact" ForeColor="red" ControlToValidate="TextBox5" ValidationExpression="\d{10}"></asp:RegularExpressionValidator>

                                           </tr>
                                         <tr>
                                        <th>  <asp:TextBox ID="TextBox6" runat="server" type="text"  CssClass="form-control" placeholder="password" TextMode="Password"></asp:TextBox>
                     <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" ErrorMessage="**Required" ForeColor="Red" ControlToValidate="TextBox6"></asp:RequiredFieldValidator>
</th>                           <asp:RegularExpressionValidator ID="RegularExpressionValidator4" ForeColor="Red"   ValidationExpression="^(?=.*[A-Za-z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$"  runat="server" ControlToValidate="TextBox6" ErrorMessage="Please include a strong password which include characters,numerals,specialcharacters  and minimum 8 characters"></asp:RegularExpressionValidator>

                                           </tr>
                                         <tr>
                                        <th>   <asp:TextBox ID="TextBox7" runat="server" type="text"  CssClass="form-control" placeholder="Address" TextMode="SingleLine" ></asp:TextBox>
                   <asp:RequiredFieldValidator ID="RequiredFieldValidator7" runat="server" ErrorMessage="**Required" ForeColor="Red" ControlToValidate="TextBox7"></asp:RequiredFieldValidator>
</th>
                                           </tr>
                                          <tr>
                                        <th>  <asp:DropDownList ID="DropDownList1" runat="server" CssClass="form-control">
                                            <asp:ListItem>User</asp:ListItem>
                                            <asp:ListItem>Auditor</asp:ListItem>
                                              </asp:DropDownList>
 </th>
                                           </tr>
                                    <tr><th>
                                        <asp:LinkButton ID="LinkButton1" runat="server"   CssClass="btn btn-primary" OnClick="LinkButton1_Click">Register</asp:LinkButton>  </th></tr>
                                    </table>
                                   
                                  
                   
                  
                 
                 
                   
					
                                </div>

                            </div>
                        </div>
                    </div>
                </section>
            </div>
        </div>
    </div>
    <!-- //bootstrap-pop-up for login and register-->

    <!-- js -->
    <script src="js/jquery-2.2.3.min.js"></script>
    <!-- //js -->
    <!-- about numscroller -->
    <script src="js/numscroller-1.0.js"></script>
    <!-- //about numscroller -->
    <!-- banner Slider starts Here -->
    <script src="js/responsiveslides.min.js"></script>
    <script>
        // You can also use "$(window).load(function() {"
        $(function () {
            // Slideshow 3
            $("#slider3").responsiveSlides({
                auto: true,
                pager: true,
                nav: false,
                speed: 500,
                namespace: "callbacks",
                before: function () {
                    $('.events').append("<li>before event fired.</li>");
                },
                after: function () {
                    $('.events').append("<li>after event fired.</li>");
                }
            });

        });
    </script>
    <!-- //banner slider script ends -->
    <!-- sign in and signup pop up toggle script -->
    <script>
        $('.toggle').click(function () {
            // Switches the Icon
            $(this).children('i').toggleClass('fa-pencil');
            // Switches the forms  
            $('.form').animate({
                height: "toggle",
                'padding-top': 'toggle',
                'padding-bottom': 'toggle',
                opacity: "toggle"
            }, "slow");
        });
    </script>
    <!-- sign in and signup pop up toggle script -->
    <!-- team desoslide-JavaScript -->
    <script src="js/jquery.desoslide.js"></script>
    <script>
        $('#demo1_thumbs').desoSlide({
            main: {
                container: '#demo1_main_image',
                cssClass: 'img-responsive'
            },
            effect: 'sideFade',
            caption: true
        });
    </script>
    <!-- //team desoslide-JavaScript -->
    <!-- Flexslider-js for-testimonials -->
    <script src="js/jquery.flexisel.js"></script>
    <script>
        $(window).load(function () {
            $("#flexiselDemo1").flexisel({
                visibleItems: 1,
                animationSpeed: 1000,
                autoPlay: false,
                autoPlaySpeed: 3000,
                pauseOnHover: true,
                enableResponsiveBreakpoints: true,
                responsiveBreakpoints: {
                    portrait: {
                        changePoint: 480,
                        visibleItems: 1
                    },
                    landscape: {
                        changePoint: 640,
                        visibleItems: 1
                    },
                    tablet: {
                        changePoint: 768,
                        visibleItems: 1
                    }
                }
            });

        });
    </script>
    <!-- //Flexslider-js for-testimonials -->
    <!-- start-smooth-scrolling -->
    <script src="js/move-top.js"></script>
    <script src="js/easing.js"></script>
    <script>
        jQuery(document).ready(function ($) {
            $(".scroll").click(function (event) {
                event.preventDefault();

                $('html,body').animate({
                    scrollTop: $(this.hash).offset().top
                }, 1000);
            });
        });
    </script>
    <!-- //end-smooth-scrolling -->
    <!-- smooth-scrolling-of-move-up -->
    <script>
        $(document).ready(function () {
            /*
            var defaults = {
                containerID: 'toTop', // fading element id
                containerHoverID: 'toTopHover', // fading element hover id
                scrollSpeed: 1200,
                easingType: 'linear' 
            };
            */

            $().UItoTop({
                easingType: 'easeOutQuart'
            });

        });
    </script>
    <script src="js/SmoothScroll.min.js"></script>
    <!-- //smooth-scrolling-of-move-up -->
    <!-- gallery smoothbox -->
    <script src="js/smoothbox.jquery2.js"></script>
    <!-- //gallery smoothbox -->
    <!-- Bootstrap core JavaScript
 ================================================== -->
    <!-- Placed at the end of the document so the pages load faster -->
    <script src="js/bootstrap.js"></script>
        </form>
</body>

</html>