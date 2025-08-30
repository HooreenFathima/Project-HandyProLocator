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
        <title>Notification View Page </title>
    </head>
    <body>
        <h1 align="center"><u><b> Feedback , Complaints , User Experience</b></u></h1>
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
                             
                             Class.forName("com.mysql.jdbc.Driver");
                             Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/handypro", "root", "root");
                             PreparedStatement ps=con.prepareStatement("select * from notification");
                             ResultSet result=ps.executeQuery();
                             %>
                             <table align="center" border="3" width="500">
                                 <tr>
                                     <td align="center">NAME</td>
                                     <td align="center">EMAIL</td>
                                     <td align="center">CATEGORY</td>
                                     <td align="center">SERVICE PERSON NAME</td>

                                     <td align="center">FEEDBACK</td>
                                     <td align="center">READ</td>
                                </tr>
                             
                             
                             <%
                             while(result.next())
                             {  
                                 
                                 String name=result.getString(1);
                                 String email=result.getString(2);
                                 String cat=result.getString(3);
                                 String pname=result.getString(4);

                                 String feed=result.getString(5);
                               

                                 %>
                                 <tr>
                          
                                     <td align="center"><%=name%></td>
                                     <td align="center"><%=email%></td>
                                     <td align="center"><%=cat%></td>
                                      <td align="center"><%=pname%></td>
                                     <td align="center"><%=feed%></td>
                                     <td align="center"><a href="read.jsp?<%=name%>">Mark as Read</a></td>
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
