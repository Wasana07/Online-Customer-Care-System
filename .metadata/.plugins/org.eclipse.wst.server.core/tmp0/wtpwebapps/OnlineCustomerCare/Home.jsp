<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<link rel = "Stylesheet" href = "https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
        <link rel = "Stylesheet" href = "home.css">
        
        <link rel = "Stylesheet" href = "css/swiper-bundle.min.css">
        
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

     <nav class="nav-container">

	<ul class="right-side">
	<li><a href="Home.jsp">Home</a></li>
	
	<li><a href="Services.jsp">Services</a></li>
	
	</ul>
	
	<ul class="left-side">
	<li><a href="login.jsp">User Login</a></li>
	</ul>

</nav>

 <!--Home-->

 <section class="home">
        <div class=" swiper home-slider">
  
            <div class=" swiper-wrapper ">

                <div class=" swiper-slide slide" style="background: url(image/customer-service.jpg) no-repeat">
                    <div class="content">
                  <span>WE LISTEN,WE CARE, WE SERVE</span> 
                        <h3>Customer Services</h3>
                   <!--       <p>sdfkjgsdfshjsdcvisdv sdsfvjsdbfns dsfvkjsdfhj dsfjsdf sdfsj dcsd.</p>-->
                        <a href="" class="btn">READ MORE</a>
                    </div>
                </div>

                

            </div>
                <div class="swiper-button-next"></div>
                <div class="swiper-button-prev"></div>

        </div>
    </section>



     <!--services-->
 
        
<div  class ="slide-container ">
<h1>..........OUR CUSTOMER CARE SERVICES............</h1>
	<div class="slide-content">
		<div class="card-wrapper ">
		
		<!-- Booking Support -->
			<div class="card ">
				<div class="image-content">
				
				<span class="overlay"></span>
				
				<div class="card-image">
					<img src ="image1/booking.jpg" class="card-img">
					</div>
				</div>
				<div class="card-content">
				<h2 class="name">Room Booking Assistance</h2><br>
				<p class="description">We understand that providing exceptional customer care services is not just about addressing concerns and inquiries; it's also about offering value, savings, and a delightful experience to our loyal customers.That's why we assist our guests with seamless booking services, modifications, and special room requests to ensure your stay is stress-free.</p>
				<button class="button">View More</button>
				</div>
				
			</div>
			
		</div>
		
		<!-- Concierge -->	
	     <div class="card ">
				<div class="image-content">
				
				<span class="overlay"></span>
				
				<div class="card-image">
					<img src ="image1/conciarge-service.jpeg" class="card-img">
					</div>
				</div>
				<div class="card-content">
				<h2 class="name">Concierge Services</h2><br>
				<p class="description">Welcome to our Support Online Customer Care platform, where our 24/7 concierge team  provides personalized services to guests, acting as a go-to resource for local information, reservations, and special requests. They enhance the guest experience by assisting with things like room reservations, transportation, and local recommendations, ensuring a smooth and memorable stay.</p>
				<button class="button">View More</button>
				</div>
				
			</div>
			
        <!-- Maintenance -->
	     <div class="card ">
				<div class="image-content">
				
				<span class="overlay"></span>
				
				<div class="card-image">
					<img src ="image1/support.jpg" class="card-img">
					</div>
				</div>
				<div class="card-content">
				<h2 class="name">In-Room Support</h2><br>
				<p class="description">We understand that excellent customer service is the cornerstone of any successful business, and we're here to provide you with a  services  to meet your needs and your expectations.Have a technical issue or need extra amenities? Our in-room support team is just a click away to resolve your concerns promptly.</p>
				<button class="button">View More</button>
				</div>
				
		</div>
			
		<!-- Feedback -->
	     <div class="card ">
				<div class="image-content">
				
				<span class="overlay"></span>
				
				<div class="card-image">
					<img src ="image1/feedback.jpg" class="card-img">
					</div>
				</div>
				<div class="card-content">
				<h2 class="name">Feedback And Complaints</h2><br>
				<p class="description">Welcome to our Hotel Online Customer Care platform.we value your feedback  and strive to enhance every aspect of your stay. Let us know how we can improve your experience. All submissions are handled with care and priority.</p>
				<button class="button">View More</button>
				</div>
				
			</div>
		
	</div>
	

</div>



<!-- About Section -->

<section class="home-about">
    <h1 class="heading-title"></h1>
    <div class="box-container">

        <div class="box">
            <div class="image">
                <img src="image1/hotelAbout.jpg">
            </div>
        
    <div class="content">
        <h3>
            ABOUT US
        </h3>
        <p>We are committed to delivering exceptional service to every guest. Whether you're here for business or leisure, our hotel offers comfort, convenience, and personalized care at every step.
        </p>
        <a href="" class="btn">read more</a>
    </div>
    </div>

   
</div>

</section>


<!-- Contact Section -->
<section class="home-about">
    <h1 class="heading-title"></h1>
    <div class="box-container">

        <div class="box">
            <div class="image">
                <img src="image1/contact.jpg">
            </div>
        
    <div class="content">
        <h3>
            CONTACT US
        </h3>
        <p>Need help with your stay or have a special request? Our customer care team is available 24/7 to assist you—whether through live chat, a quick phone call, or in person at the front desk. We’re here to help with everything from extra amenities and room adjustments to local recommendations and urgent concerns.</p>
        <a href="" class="btn">read more</a>
    </div>
    </div>

   
</div>


</section>
 


<!-- footer -->
        
        <section class="footer">
    <div class="box-container">
        <div class="box">

            <h3>quick link </h3>
            <a href="#"><i  class="fas fa-angle-right"></i>Home</a>
            <a href="#"><i  class="fas fa-angle-right"></i>About US</a>
            <a href="#"><i  class="fas fa-angle-right"></i>menu</a>
            <a href="#"><i  class="fas fa-angle-right"></i>services</a>

        
        </div>

        <div class="box">

            <h3>extra link </h3>
            <a href="#"><i  class="fas fa-angle-right"></i>Ask question</a>
            <a href="#"><i  class="fas fa-angle-right"></i>About Us</a>
            <a href="#"><i  class="fas fa-angle-right"></i>Privacy Policy</a>
            <a href="#"><i  class="fas fa-angle-right"></i>Terms User</a>
        
        </div>

        <div class="box">

            <h3>Contact Info </h3>
            <a href="#"><i  class="fas fa-phone"></i>+122-675363563</a>
            <a href="#"><i  class="fas fa-phone"></i>+111-435627827</a>
            <a href="#"><i  class="fas fa-envelope"></i>support@hotelcare.lk</a>
            <a href="#"><i  class="fas fa-map"></i>katunayaka,Srilanka</a>
        
        </div>

        <div class="box">
            <h3>Follow Us</h3>
            <a href="#"><i class="fab fa-facebook"></i>facebook</a>
            <a href="#"><i class="fab fa-instagram"></i>instagram</a>
            <a href="#"><i class="fab fa-twitter"></i>twitter</a>
            <a href="#"><i class="fab fa-linkedin"></i>linkedin</a>


        </div>

    </div>

    <div class="credit">Create By <span>Handy</span> |all right reserved| </div>

</section>


</body>
</html>