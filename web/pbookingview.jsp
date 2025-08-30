<%-- 
    Document   : facview
    Created on : Apr 26, 2025, 1:00:58 PM
    Author     : DELL
--%>
<%@page  import="java.sql.*" %>
<%@page import="javax.sql.*" %>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link rel="stylesheet" href="css/userview.css">
        <title>BOOKING View Page </title>
    </head>
    <body>
        <h1 align="center"><u> View</u></h1>
        <div class="hero_area">
<div class="navbar">
              <ul class="navbar-nav  ">
                <li class="nav-item active">
                  <a class="nav-link" href="index.html">Home <span class="sr-only">(current)</span></a>
                </li>
                          
                  <li class="nav-item">
                  <a class="nav-link" href="signin.html"> Logout</a>
                </li>
              </ul>
            </div>
        </div> 
       
                    
                        <%
                         try
                         {
                             String apdate=request.getParameter("apdate");
                             System.out.println(apdate);
                             Class.forName("com.mysql.jdbc.Driver");
                             Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/handypro", "root", "root");
                             PreparedStatement ps=con.prepareStatement("select * from pBooking where bookingDate=?");
                             ps.setString(1,apdate);
                             ResultSet result=ps.executeQuery();
                             %>
                             <table align="center" border="3" width="500">
                                 <tr>
                                     <td align="center">NAME</td>
                                    
                                     <td align="center">GENDER</td>
                                     <td align="center">ADDRESS</td>
                                     <td align="center">PHONE NO</td>
                                     <td align="center">EMAIL ID</td>
                                     <td align="center">GADGET</td>
                                     <td align="center">ISSUE</td>
                                      <td align="center">PREFERRED DATE</td>
                                      <td align="center">PREFERRED TIME</td>
                                     <td align="center">STATUS</td>
                                     
                                 </tr>
                             
                             
                             <%
                             while(result.next())
                             {  
                                 
                                 String name=result.getString(1);
                                 String gender=result.getString(2);
                                 String address=result.getString(3);
                                 String phone=result.getString(4);
                                 String email=result.getString(5);
                                 String gadget=result.getString(6);
                                 String issue=result.getString(7);
                                 String date=result.getString(8);
                                 String time=result.getString(9);
                                 String status=result.getString(10);
                                 %>
                                 <tr>
                               
                                     <td align="center"><%=name%></td>
                                     <td align="center"><%=gender%></td>
                                     <td align="center"><%=address%></td>
                                     <td align="center"><%=phone%></td>
                                     <td align="center"><%=email%></td>
                                     <td align="center"><%=gadget%></td>
                                     <td align="center"><%=issue%></td>
                                      <td align="center"><%=date%></td>
                                     <td align="center"><%=time%></td>
                                     <% if(status.equalsIgnoreCase("waiting"))
                                     {
                                         %>
                                          <td align="center"><a href="pBookingAprove.jsp?date=<%=date%>">APPROVE</a></td>
                                        <% } else { %>
                                        <td align="center"><a href="pBookingDisaprove.jsp?date=<%=date%>">DISAPPROVE</a></td>
                                    <% } %>
                                     
                                 </tr>
                                 
                                 <%
                             }
                             %>
                                 </table>
                                 <%
                             result.close();
                             ps.close();
                             con.close();
                         }
                         catch(Exception ex)
                         {
                             ex.printStackTrace();
                         }


                            %>
                          
                    </h2>

    </body>
</html>
