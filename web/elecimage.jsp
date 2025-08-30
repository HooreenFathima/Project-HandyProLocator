<%-- 
    Document   : facview
    Created on : Apr 26, 2025, 1:00:58 PM
    Author     : DELL
--%>
<%@page import="java.io.OutputStream"%>
<%@page  import="java.sql.*" %>
<%@page import="javax.sql.*" %>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
   
               
                    
                        <%
                         try
                         {
                             String name=request.getQueryString();
                             Class.forName("com.mysql.jdbc.Driver");
                             Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/handypro", "root", "root");
                             PreparedStatement ps=con.prepareStatement("select ProfilePhoto from electrician where Name=?");
                             ps.setString(1,name);
                             ResultSet result=ps.executeQuery();
                             Blob image=null;
                             byte[] imgData=null;
                             if(result.next())
                             {
                                 image=result.getBlob(1);
                                 imgData=image.getBytes(1,(int)image.length());
                             }
                             //display image
                             response.setContentType("image/jpg");
                             OutputStream o=response.getOutputStream();
                             o.write(imgData);
                             o.flush();
                             o.close();
                            
                         }
                         catch(Exception ex)
                         {
                             ex.printStackTrace();
                         }

                            %>
                          
            