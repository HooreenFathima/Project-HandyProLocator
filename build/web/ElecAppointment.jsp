<%@page import="java.io.FileInputStream"%>
<%@page import="java.io.PrintWriter"%>
<%@page  import="java.sql.*" %>
<%@page import="javax.sql.*" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
        try 
        {
           
                    String name=request.getParameter("name");
                    String gender=request.getParameter("gender");
                    String address=request.getParameter("address");
                    String phone=request.getParameter("phno");
                    String email=request.getParameter("email");
                    String gadget=request.getParameter("gname");
                    String issue=request.getParameter("issue");
                    String Adate=request.getParameter("date");
                    String Atime=request.getParameter("time");
                    String status="waiting";
                     Class.forName("com.mysql.jdbc.Driver");
                     Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/handypro","root","root");
                     PreparedStatement ps=con.prepareStatement("insert into ebooking values(?,?,?,?,?,?,?,?,?,?)");
                     ps.setString(1,name);
                     ps.setString(2, gender);
                     ps.setString(3, address);
                      ps.setString(4,phone);
                     ps.setString(5, email);
                     ps.setString(6,gadget );
                     ps.setString(7, issue);
                      ps.setString(8,Adate);
                     ps.setString(9,Atime);
                     ps.setString(10,status);
                     int result=ps.executeUpdate();
                     if(result==1)
                     {
                         RequestDispatcher rd = request.getRequestDispatcher("userIndex.html"); // Assuming admin.jsp exists
                         rd.forward(request, response);
                     }
                     else{
                          RequestDispatcher rd = request.getRequestDispatcher("ElecAppointment.jsp"); // Assuming admin.jsp exists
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