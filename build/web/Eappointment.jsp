<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Appointment form</title>
    <link rel="stylesheet" href="css/signin.css">
</head>
<body>
    <div class="sign-up">
        <h2>
         Electrician Service Booking Form
        </h2>
      </div>
      <form action="ElecAppointment.jsp" method="post">
          <div class="navbar">
              <ul class="navbar-nav  ">
                <li class="nav-item active">
                  <a class="nav-link" href="index.html">Home <span class="sr-only">(current)</span></a>
                </li>
              </ul>
           </div>
          <p align="center"><b>Client Information</b></p> 
         <div class="register">Name
          <input type="text" name="name" placeholder="Name" required/>
        </div>
        
          <div class="register">Gender
              <select name="gender">
                  <option>Female</option>
                  <option>Male</option>
                  <option>Others</option>
              </select>
        </div>
        <div class="register">Address
          <input type="text" name="address" placeholder="Address" required/>
        </div>
        <div class="register">Phone Number
            <input type="text"  name="phno" placeholder="Phone Number" required/>
          </div>
        <div class="register">Email
            <input type="text"  name="email" placeholder="Email ID" required/>
          </div>
      <p align="center">GADGET Information</p> 
      <div class="register">Gadget Name
            <input type="text"  name="gname" placeholder="Gadget Name" required/>
          </div>

         <div class="register">Issue
             <textarea rows="5" name="issue" col="30" placeholder="Enter your issue here" required/></textarea>
        </div>
      
        
       <p align="center">Booking Details</p> 
                 <div class="register">Preferred Booking Date
            <input type="date"  name="date" placeholder="Booking Date" required/>
          </div>
         <div class="register">Preferred Booking Time
            <input type="time"  name="time" placeholder="Booking Time" required/>
          </div>
        <div class="register"> 
          <input type="submit" value="Request Booking" placeholder="submit" />
        </div>
      </form>
</body>
</html>