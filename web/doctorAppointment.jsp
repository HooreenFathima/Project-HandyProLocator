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
          Doctor Appointment
        </h2>
      </div>
      <form action="appointment.jsp" method="post">
          <div class="navbar">
              <ul class="navbar-nav  ">
                <li class="nav-item active">
                  <a class="nav-link" href="index.html">Home <span class="sr-only">(current)</span></a>
                </li>
              </ul>
           </div>
          <p align="center"><b>Patient Information</b></p> 
         <div class="register">Name
          <input type="text" name="name" placeholder="Name" required/>
        </div>
        <div class="register">Date of Birth
            <input type="date"  name="dob" placeholder="date of birth" required/>
          </div>
          <div class="register">Gender
              <select name="gender">
                  <option>Female</option>
                  <option>Male</option>
                  <option>Others</option>
              </select>
        </div>
          <p align="center"><b>Contact Information</b></p> 
         <div class="register">Address
          <input type="text" name="address" placeholder="Address" required/>
        </div>
        <div class="register">Phone Number
            <input type="text"  name="phno" placeholder="Phone Number" required/>
          </div>
        <div class="register">Email
            <input type="text"  name="email" placeholder="Email ID" required/>
          </div>
          <p align="center"><b>Medical Information</b></p> 
         <div class="register">Medical History
             <textarea rows="5" name="history" col="30" placeholder="Enter your medical History" required/></textarea>
        </div>
        <div class="register">Do you have any kind of Allergies?
              <select name="allergies">
                  <option>yes</option>
                  <option>no</option>
                  
              </select>
        </div>
        <div class="register">Are you taking medication from any other physician?
              <select name="medication">
                  <option>yes</option>
                  <option>no</option>
              </select>
        </div>
         <div class="register">Is it related to your family disease?
              <select name="familydisease">
                  <option>yes</option>
                  <option>no</option>
                  
              </select>
        </div>
          <p align="center"><b>Appointment Details</b></p> 
         <div class="register">Reason to visit
             <textarea rows="5" name="reason" col="30" placeholder="Enter your medical Condition" required/></textarea>
        </div>
         <div class="register">Preferred Appointment Date
            <input type="date"  name="date" placeholder="Appointment Date" required/>
          </div>
         <div class="register">Preferred Appointment time
            <input type="time"  name="time" placeholder="Appointment Time" required/>
          </div>
        <div class="register"> 
          <input type="submit" value="Make An Appointment" placeholder="submit" />
        </div>
      </form>
</body>
</html>