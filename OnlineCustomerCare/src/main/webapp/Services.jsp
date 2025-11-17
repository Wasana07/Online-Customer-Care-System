<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Services</title>
</head>
<style>

body {
    font-family: Arial, sans-serif;
    background-color:lightseagreen;
    margin: 0;
    padding: 0;
}

header {
    background-color: #333;
    color: #fff;
    text-align: center;
    padding: 20px;
}

.back {
    text-align: left;
    margin: 20px;
}

.back a {
    display: inline-block;
    background-color: #fff;
    color: #333;
    padding: 10px 20px;
    text-decoration: none;
    border-radius: 5px;
    font-weight: bold;
    transition: background-color 0.3s, color 0.3s;
    box-shadow: 2px 2px 8px rgba(0,0,0,0.2);
}

.back a:hover {
    background-color:blue;
    color: #fff;
}


h1 {
    margin: 0;
}

.service {
    background-color:dimgrey;
    border: 1px solid #ccc;
    margin: 20px;
    padding: 10px 14px;
    align-items: center;
    border-radius: 5px;
    box-shadow: 0 0 5px #ccc;
}
.service image{
	position: relative;
	height: 150px;
	width: 150px;
	border-radius: 10%;
	padding: 10px;
}
.center-image {
    text-align: center;
}

.center-image img {
    max-width: 100%;
    height: auto;
    display: inline-block;
    margin: 50px;
}

img {
	image-rendering:inherit;
    max-width: 45%;
    height: 50%;
    margin-right: 75x;
    margin-left: 75px;
    align-items: center;
    padding: 10px 14px;
}

h2 {
    font-size: 24px;
    margin-top: 10px;
 
}

p {
    font-size: 20px;
    margin: 10px 0;
    font-weight: bold;
}


</style>


<body>
    <header>
        <h1>Hotel Customer Care Services</h1>
     </header>
     <div class="back">
         <a href="Home.jsp" class="btn">Home</a>
     </div>
    
    
    <section class="service">
    <h2>Room Booking Assistance</h2>
        <img src="image/service1.jpg" class="card-img" >
        
        <p>With a focus on quality, innovation, and customer satisfaction, we've crafted our room booking  service to meet the evolving demands of today's dynamic hospitality landscape. Our team of experts has combined industry knowledge and technological expertise to develop a seamless , user-friendly experience for guests and staff alike.</p>
        <p>We don't just offer a service; we provide a complete hospitality experience. From selecting the perfect room to customizing your stay, our booking assistance ensures every detail is taken care of. With a strong commitment to guest satisfaction, we’re here to support you through every step of the reservation process.</p>
        <p>Discover the endless possibilities with our room booking and experience a world of convenience, efficiency, and innovation. Join the growing number of satisfied guests who have made the smart choice by choosing us as their trusted hospitality partner.</p> 
        <p>Step into a world of personalized service and modern convenience. Whether you're a solo traveler booking a weekend getaway or a corporate guest arranging long-term stays, our room booking  is your gateway to stress-free  and enhanced hotel experiences.</p>
    </section>

    <section class="service">
    <h2>Check-in / Check-out Support</h2>
    <div class="image">
        <img src="image/service2.jpg"  class="card-img">
        </div>
        <p>Need help with your arrival or departure? Our team is here to guide you through the check-in and check-out process.</p>
        <p>We can provide details about timings, ID requirements, and any special requests you may have.</p>
        <p> Whether you're arriving early or leaving late, just reach out to customer care for smooth and hassle-free support.</p>
    </section>
    
    <section class="service">
    <h2>Technical Support</h2>
    <div class="image">
        <img src="image/service3.jpeg" width="100%" height="550px" alt="Service 3" >
        </div>
        
        <p>Having trouble connecting to the hotel Wi-Fi or using smart room features? Our technical support team is available around the clock to help you stay connected and comfortable.</p>
        <p>Whether it's adjusting the in-room temperature through smart controls or getting assistance with TV or entertainment systems, we're just a call or message away.</p>
       <p>We aim to resolve technical issues quickly and efficiently so you can relax and enjoy your stay without interruptions.</p>
    </section>
       
  
    
    <section class="service">
    <h2>Account and Billing</h2>
        <img src="image/service4.jpg" width="100%" height="550px" alt="Service 4" >
        
        <p>>Need help understanding your charges or room rates? Our support team can provide a clear breakdown of your bill anytime.</p>
       <p>You can also get assistance managing your booking details, including upgrades, changes, or cancellations.</p>
        <p>If you require an invoice, refund, or billing correction, we’re here to process your request quickly and accurately.</p>
    </section>
    
    <section class="service">
    <h2>Room Service Requests</h2>
        <img src="image/service5.jpg" width="100%" height="550px" alt="Service 5" >
        
       <p>Craving a meal or a late-night snack? You can easily place food and beverage orders through our customer care team.</p>
        <p>Need extra towels,or cleaning? Just send a message or call, and our housekeeping staff will handle your request promptly.</p>
       <p>We’re here to make your stay more comfortable by delivering anything you need, right to your room.</p>
    </section>
    
    <section class="service">
    <h2>Complaints and Feedback</h2>
        <img src="image/service6.jpg" width="100%" height="550px" alt="Service 6" >
        
        <p>If something isn't right during your stay, let us know. We're here to resolve issues quickly and professionally.</p>
       <p>Your feedback helps us improve our services. We welcome suggestions on how we can make your experience better.</p>
        <p>Enjoyed your stay? We'd love to hear your compliments too! Every message matters and helps us serve you better.</p>
    </section>
    
    <section class="service">
    <h2>Accessibility Services</h2>
        <img src="image/service7.jpg" width="100%" height="550px" alt="Service 7" >
        
       <p>We’re committed to making every guest feel welcome. Our team offers support and services for guests with disabilities.</p>
       <p>From accessible rooms to mobility assistance, we provide personalized help to ensure a smooth and comfortable stay.</p>
       <p>If you need specific accommodations or resources, just let us know — we’re here to assist you at every step.</p>
    </section>
    
    <section class="service">
    <h2>Promotion and Discounts</h2>
        <img src="image/service8.jpg" width="100%" height="550px" alt="Service 8" >
        
        <p>Looking for the best deals? Our customer care team can help you find current discounts and limited-time offers.</p>
       <p>Ask about loyalty rewards and exclusive packages available only to our returning or long-stay guests.</p>
        <p> Stay informed through our support channels and make the most of your stay while saving more.</p>
    </section>

   
</body>
</html>
