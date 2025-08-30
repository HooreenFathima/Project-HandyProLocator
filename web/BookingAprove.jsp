<%-- 
    Document   : facview
    Created on : Apr 26, 2025, 1:00:58 PM
    Author     : DELL
--%>
<%@page import="Alerts.SendMail"%>
<%@page import="javax.mail.MessagingException"%>
<%@page import="javax.mail.Transport"%>
<%@page import="javax.mail.internet.InternetAddress"%>
<%@page import="javax.mail.internet.MimeMessage"%>
<%@page import="javax.mail.Message"%>
<%@page import="javax.mail.Session"%>
<%@page import="javax.mail.PasswordAuthentication"%>
<%@page import="java.util.Properties"%>
<%@page  import="java.sql.*" %>
<%@page import="javax.sql.*" %>

<%@page contentType="text/html" pageEncoding="UTF-8"%>

       
                    
                        <%
                         try
                         {
                             String adate=request.getParameter("date");
                            
                             Class.forName("com.mysql.jdbc.Driver");
                             Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/handypro", "root", "root");
                             PreparedStatement ps=con.prepareStatement("update ebooking set status='Approved' where bookingDate=? and status='waiting'");
                             ps.setString(1,adate);
                             int result=ps.executeUpdate();
                             if (result==1)
                             {
                                new SendMail().secretMail("your booking request has been accepted and scheduled on your preferred date","vadde.seetha@gmail.com",adate);
                             
               %>
               <script>alert('Approved Successfully!');
                   window.location.href="Ebookingview.jsp";
                   </script>
                   <%
           }
           else
           {
                new SendMail().secretMail("your booking request has been denied by Electrician , please try another date","vadde.seetha@gmail.com",adate);
                             
                response.sendRedirect("Ebookingview.jsp?message=failure");
           }
                              ps.close();
                             con.close();
                         }
                         catch(Exception ex)
                         {
                             ex.printStackTrace();
                         }


                            %>
                          
                    

