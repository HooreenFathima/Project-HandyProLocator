
<%@page import="java.sql.*"%>
<%@page import="javax.sql.*"%>
<% 
        String email = request.getParameter("email");
        String password = request.getParameter("pwd");

        try  {
           
                    
                     Class.forName("com.mysql.jdbc.Driver");
                     Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/handypro","root","root");
                     PreparedStatement ps=con.prepareStatement("select * from electrician where Email=? and password=? and status='Approved'");
                     ps.setString(1, email);
                     ps.setString(2, password);
                     ResultSet result=ps.executeQuery();
                     if(result.next())
                     {     String ecname=result.getString(2);
                         session.setAttribute("electname",ecname);
                 RequestDispatcher rd = request.getRequestDispatcher("elecHome.html"); // Assuming admin.jsp exists
                rd.forward(request, response);
                      
                     }
                     else
                     {
                          RequestDispatcher rd = request.getRequestDispatcher("signinElec.html"); // Assuming admin.jsp exists
                          rd.forward(request, response);
                     }
                    result.close();
                    ps.close();
                    con.close();
                   }
                catch(Exception ex)
                {
                   ex.printStackTrace();
                }
        
%>