<%-- 
    Document   : facview
    Created on : Apr 26, 2025, 1:00:58 PM
    Author     : DELL
--%>
<%@page  import="java.sql.*" %>
<%@page import="javax.sql.*" %>

<%@page contentType="text/html" pageEncoding="UTF-8"%>

       
                    
                        <%
                         try
                         {
                               String adate=request.getParameter("date");
                             Class.forName("com.mysql.jdbc.Driver");
                             Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/handypro", "root", "root");
                             PreparedStatement ps=con.prepareStatement("update appointment set status='waiting' where AppointmentDate=? and status='Approved'");
                             ps.setString(1,adate);
                             int result=ps.executeUpdate();
                             
                            
                             if (result==1)
           {
               %>
               <script>alert('your Appointment request has been denied by Doctor , please try another date!');
                   window.location.href="Appointmentview.jsp";
                   </script>
                   <%
           }
           else
           {
                response.sendRedirect("Appointmentview.jsp?message=failure");
           }
                              ps.close();
                             con.close();
                         }
                         catch(Exception ex)
                         {
                             ex.printStackTrace();
                         }


                            %>
                          
                    

