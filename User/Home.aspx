<%@ Page Title="" Language="C#" MasterPageFile="~/User/AdminMasterPage.master" AutoEventWireup="true" CodeFile="Home.aspx.cs" Inherits="User_Home" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
       <link href="../Content/bootstrap.min.css" rel="stylesheet" />
    <link href="css/StyleSheet.css" rel="stylesheet" />
    
    <div class="row">
        <div class="col-lg-6">
            <p align="justify" style="font-size:small">
          &nbsp;&nbsp;&nbsp;&nbsp;Due to the separation of outsourced data management and ownership, 
                user loses the direct control over outsourced data. Therefore, the cloud executes all of the acts (e.g., data erasure) over outsourced data.
                 However, the dishonest cloud may keep the data maliciously. 
                To solve this problem, a new solution is proposed in this paper, which is able to reach fine-grained data erasure.
                 In our protocol, if some outsourced data blocks are no longer needed, the user is able to remove them flexibly, while the useful data blocks remain in the cloud. 
                After that, the user could check the erasure outcome efficiently. Secure data deletion effectively erases or overwrites all traces of existing data 
                The original data on that device becomes inaccessible and cannot be reconstructed.
                 In our protocol, if some outsourced data blocks are no longer needed, the user is able to remove them flexibly, while the useful data blocks remain in the cloud. 
                After that, the user could check the erasure outcome efficiently. Secure data deletion effectively erases or overwrites all traces of existing data 
                The original data on that device becomes inaccessible and cannot be reconstructed.
            </p>
        </div>


         
<div class="col-lg-6">
  <div class="slideshow-container">
    <!-- Full-width images with number and caption text -->
    <div class="mySlides">
      <img src="images/banner.jpg" style="width:100%" height="250px">
      <div class="text">Secure Your Data With Smart Wipe</div>
    </div>

    <div class="mySlides">
      <img src="images/ban4.jpg" style="width:100%" height="250px">
      <div class="text">Think Smarter</div>
    </div>

    <div class="mySlides">
      <img src="images/ban6.jpg" style="width:100%" height="250px">
      <div class="text">Track Your DEletion</div>
    </div>

    <!-- Next and previous buttons -->
    <a class="prev" onclick="plusSlides(-1)">&#10094;</a>
    <a class="next" onclick="plusSlides(1)">&#10095;</a>
  </div>
  <br>

  <!-- The dots/circles -->
  <div style="text-align:center">
    <span class="dot" onclick="currentSlide(1)"></span>
    <span class="dot" onclick="currentSlide(2)"></span>
    <span class="dot" onclick="currentSlide(3)"></span>
  </div>
</div>

<style>
/* Container for fade effect */
.slideshow-container {
  position: relative;
  max-width: 100%;
}

.mySlides {
  display: none;
  position: absolute;
  width: 100%;
  opacity: 0;
  transition: opacity 1s ease-in-out; /* Smooth fade */
}

.mySlides.active {
  display: block;
  opacity: 1;
}

.text {
  position: absolute;
  bottom: 8px;
  left: 16px;
  color: #f2f2f2;
  font-size: 15px;
  padding: 8px 12px;
  text-align: center;
}

.dot {
  height: 15px;
  width: 15px;
  margin: 0 2px;
  background-color: #bbb;
  border-radius: 50%;
  display: inline-block;
  transition: background-color 0.6s ease;
}

.active-dot {
  background-color: #717171;
}
</style>

<script>
    let slideIndex = 0;
    showSlides();

    function showSlides() {
        const slides = document.getElementsByClassName("mySlides");
        const dots = document.getElementsByClassName("dot");

        for (let i = 0; i < slides.length; i++) {
            slides[i].classList.remove("active");
        }
        slideIndex++;
        if (slideIndex > slides.length) { slideIndex = 1 }

        for (let i = 0; i < dots.length; i++) {
            dots[i].className = dots[i].className.replace(" active-dot", "");
        }

        slides[slideIndex - 1].classList.add("active");
        dots[slideIndex - 1].className += " active-dot";

        setTimeout(showSlides, 3000); // Change image every 3 seconds
    }
</script>

 


          
    </div>

    <br />
       <div class="row">

              <div class="col-lg-12">

                  <p align="justify" style="font-size:small">

                      Due to the separation of outsourced data management and ownership, 
                user loses the direct control over outsourced data. Therefore, the cloud executes all of the acts (e.g., data erasure) over outsourced data.
                 However, the dishonest cloud may keep the data maliciously. 
                To solve this problem, a new solution is proposed in this paper, which is able to reach fine-grained data erasure.
                 In our protocol, if some outsourced data blocks are no longer needed, the user is able to remove them flexibly, while the useful data blocks remain in the cloud. 
                After that, the user could check the erasure outcome efficiently. Secure data deletion effectively erases or overwrites all traces of existing data 
                The original data on that device becomes inaccessible and cannot be reconstructed.
                  </p>

              </div>

       </div>
</asp:Content>

