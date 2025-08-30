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
                             String name=request.getQueryString();
                             Class.forName("com.mysql.jdbc.Driver");
                             Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/handypro", "root", "root");
                             PreparedStatement ps=con.prepareStatement("update plumber set status='waiting' where Name=? and status='Approved'");
                             ps.setString(1,name);
                             int result=ps.executeUpdate();
                             
                            
                             if (result==1)
           {
               %>
               <script>alert('Deactivated Successfully!');
                   window.location.href="A_plumberview.jsp";
                   </script>
                   <%
           }
           else
           {
                response.sendRedirect("A_plumberview.jsp?message=failure");
           }
                              ps.close();
                             con.close();
                         }
                         catch(Exception ex)
                         {
                             ex.printStackTrace();
                         }


                            %>
                          
                    

