<%@page import="java.io.FileInputStream"%>
<%@page import="java.io.PrintWriter"%>
<%@page  import="java.sql.*" %>
<%@page import="javax.sql.*" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
        try 
        {
           
                    String email=request.getParameter("email");
                    String name=request.getParameter("name");
                    String password=request.getParameter("pwd");
                    String phoneno=request.getParameter("phno");
                    String status="waiting";
                     Class.forName("com.mysql.jdbc.Driver");
                     Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/handypro","root","root");
                     PreparedStatement ps=con.prepareStatement("insert into users values(?,?,?,?,?)");
                     ps.setString(1,email);
                     ps.setString(2, name);
                     ps.setString(3, password);
                     ps.setString(4, phoneno);
                     ps.setString(5,status);

                     int result=ps.executeUpdate();
                     if(result==1)
                     {
                         RequestDispatcher rd = request.getRequestDispatcher("signin.html"); // Assuming admin.jsp exists
                         rd.forward(request, response);
                     }
                     else{
                          RequestDispatcher rd = request.getRequestDispatcher("signupUser.html"); // Assuming admin.jsp exists
                          rd.forward(request, response);
                     }
                    ps.close();
                    con.close();
                   }
                catch(Exception ex)
                {
                   ex.printStackTrace();
                }
        %>