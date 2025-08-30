<%@page  import="java.sql.*" %>
<%@page import="javax.sql.*" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
        String email= request.getParameter("email");
        String password= request.getParameter("password");

        try {
            if("admin@gmail.com".equalsIgnoreCase(email) && "admin".equalsIgnoreCase(password)) {
                
                RequestDispatcher rd = request.getRequestDispatcher("adminindex.html"); // Assuming admin.jsp exists
                rd.forward(request, response);
            } else {
                out.println("<h3>User Email or Password is incorrect</h3>");
                RequestDispatcher rd = request.getRequestDispatcher("signinadmin.html"); // Redirect back to login
                rd.include(request, response);
            }
        }
        catch(Exception ex)
        {
        ex.printStackTrace();
    }
%>

    
    