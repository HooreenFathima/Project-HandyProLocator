<%@page import="java.io.FileInputStream"%>
<%@page import="java.io.PrintWriter"%>
<%@page  import="java.sql.*" %>
<%@page import="javax.sql.*" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
        try 
        {
           
                    String name=request.getParameter("name");
                    String email=request.getParameter("email");
                    String category=request.getParameter("category");
                     String pname=request.getParameter("pname");
                    String feedback=request.getParameter("feedback");
                    
                     Class.forName("com.mysql.jdbc.Driver");
                     Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/handypro","root","root");
                     PreparedStatement ps=con.prepareStatement("insert into notification values(?,?,?,?,?)");
                     ps.setString(1,name);
                     ps.setString(2, email);
                     ps.setString(3,category );
                       ps.setString(4,pname );
                     ps.setString(5, feedback);
                     int result=ps.executeUpdate();
                     if(result==1)
                     {
                         RequestDispatcher rd = request.getRequestDispatcher("userIndex.html"); // Assuming admin.jsp exists
                         rd.forward(request, response);
                     }
                     else{
                          RequestDispatcher rd = request.getRequestDispatcher("Notification.jsp"); // Assuming admin.jsp exists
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