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
                             String sname=request.getQueryString();
                             Class.forName("com.mysql.jdbc.Driver");
                             Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/handypro", "root", "root");
                             PreparedStatement ps=con.prepareStatement("delete from electrician where Name=?");
                             ps.setString(1,sname);
                             int result=ps.executeUpdate();
                             
                            
                             if (result==1)
           {
               response.sendRedirect("A_electricianview.jsp?message=success");
           }
           else
           {
                response.sendRedirect("A_electricianview.jsp?message=failure");
           }
                              ps.close();
                             con.close();
                         }
                         catch(Exception ex)
                         {
                             ex.printStackTrace();
                         }


                            %>
                          
                    

