<%@page import="java.io.FileInputStream"%>
<%@page import="java.io.PrintWriter"%>
<%@page  import="java.sql.*" %>
<%@page import="javax.sql.*" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
        try 
        {
           
                    String name=request.getParameter("name");
                    String dob=request.getParameter("dob");
                    String gender=request.getParameter("gender");
                    String address=request.getParameter("address");
                    String phone=request.getParameter("phno");
                    String email=request.getParameter("email");
                    String medhistory=request.getParameter("history");
                    String allergies=request.getParameter("allergies");
                    String curmedication=request.getParameter("medication");
                    String famhistory=request.getParameter("familydisease");
                    String reason=request.getParameter("reason");
                    String Adate=request.getParameter("date");
                    String Atime=request.getParameter("time");
                    String status="waiting";
                     Class.forName("com.mysql.jdbc.Driver");
                     Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/handypro","root","root");
                     PreparedStatement ps=con.prepareStatement("insert into appointment values(?,?,?,?,?,?,?,?,?,?,?,?,?,?)");
                     ps.setString(1,name);
                     ps.setString(2, dob);
                     ps.setString(3, gender);
                     ps.setString(4, address);
                      ps.setString(5,phone);
                     ps.setString(6, email);
                     ps.setString(7, medhistory);
                     ps.setString(8, allergies);
                      ps.setString(9,curmedication);
                     ps.setString(10, famhistory);
                     ps.setString(11, reason);
                     ps.setString(12, Adate);
                     ps.setString(13,Atime);
                     ps.setString(14,status);
                     int result=ps.executeUpdate();
                     if(result==1)
                     {
                         RequestDispatcher rd = request.getRequestDispatcher("userIndex.html"); // Assuming admin.jsp exists
                         rd.forward(request, response);
                     }
                     else{
                          RequestDispatcher rd = request.getRequestDispatcher("doctorAppointment.jsp"); // Assuming admin.jsp exists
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