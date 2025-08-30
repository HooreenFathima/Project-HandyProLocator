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
        <title>User View Page </title>
    </head>
    <body>
        <h1 align="center"><u>Electrician View</u></h1>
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
                             PreparedStatement ps=con.prepareStatement("select * from electrician");
                             ResultSet result=ps.executeQuery();
                             %>
                             <table align="center" border="3" width="500">
                                 <tr>
                                     <td align="center">PHOTO</td>
                                     <td align="center">NAME</td>
                                     <td align="center">EMAIL</td>
                                     <td align="center">SHOP ADDRESS</td>
                                     <td align="center">SERVICE AREAS</td>
                                     <td align="center">FEE</td>
                                     <td align="center">YEARS OF EXPERIENCE</td>
                                     <td align="center">MOBILE</td>
                                     <td align="center">DELETE</td>
                                     <td align="center">STATUS</td>
                                     
                                 </tr>
                             
                             
                             <%
                             while(result.next())
                             {  
                                 
                                 String name=result.getString(2);
                                 String shop=result.getString(5);
                                 String email=result.getString(1);
                                 String phno=result.getString(4);
                                 String status=result.getString(11);
                                 String areas=result.getString(6);
                                 String fee=result.getString(7);
                                 String yoe=result.getString(8);
                                 
                                 %>
                                 <tr>
                                    <td align="center"><input type="image" src="elecimage.jsp?<%=name%>" style="width:100px;height:100px;"></td>
                                     <td align="center"><%=name%></td>
                                     <td align="center"><%=email%></td>
                                     <td align="center"><%=shop%></td>
                                     <td align="center"><%=areas%></td>
                                     <td align="center"><%=fee%></td>
                                     <td align="center"><%=yoe%></td>
                                     <td align="center"><%=phno%></td>
                                     <td align="center"><a href="elecdelete.jsp?<%=name%>">DELETE</a></td>
                                     <% if(status.equalsIgnoreCase("waiting"))
                                     {
                                         %>
                                          <td align="center"><a href="elecActivateAcc.jsp?name=<%=name%>&&email=<%=email%>">ACTIVATE</a></td>
                                        <% } else { %>
                                        <td align="center"><a href="elecDeactivateAcc.jsp?name=<%=name%>">DEACTIVATE</a></td>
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
