<%@page import="java.io.FileInputStream"%>
<%@page  import="java.sql.*" %>
<%@page import="javax.sql.*" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
        try
        {
        
           String email=request.getParameter("email");
           String name=request.getParameter("name");
            String password=request.getParameter("pwd");
           String phno=request.getParameter("phno");
            String shopaddress=request.getParameter("shop");
           String sareas=request.getParameter("area");
            String fee=request.getParameter("fee");
           String yoe=request.getParameter("years");
            String contact=request.getParameter("contact");
           String photo=request.getParameter("photo");
            String status="waiting";
           Class.forName("com.mysql.jdbc.Driver");
           Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/handypro","root","root");
           PreparedStatement ps=con.prepareStatement("insert into doctor values(?,?,?,?,?,?,?,?,?,?,?)");
           ps.setString(1,email);
           ps.setString(2, name);
            ps.setString(3,password);
           ps.setString(4, phno);
            ps.setString(5,shopaddress);
           ps.setString(6, sareas);
            ps.setString(7,fee);
           ps.setString(8, yoe);
            ps.setString(9,contact);
            FileInputStream fin=new FileInputStream("C:\\Gallery\\"+photo);
           ps.setBinaryStream(10,fin);
           ps.setString(11,status);
          
           int result=ps.executeUpdate();
           
                     if(result==1)
                     {
                         RequestDispatcher rd = request.getRequestDispatcher("signin.html"); // Assuming admin.jsp exists
                         rd.forward(request, response);
                     }
                     else{
                          RequestDispatcher rd = request.getRequestDispatcher("signupDoctor.html"); // Assuming admin.jsp exists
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