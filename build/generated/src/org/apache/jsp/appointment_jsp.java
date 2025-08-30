package org.apache.jsp;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.jsp.*;
import java.io.FileInputStream;
import java.io.PrintWriter;
import java.sql.*;
import javax.sql.*;

public final class appointment_jsp extends org.apache.jasper.runtime.HttpJspBase
    implements org.apache.jasper.runtime.JspSourceDependent {

  private static final JspFactory _jspxFactory = JspFactory.getDefaultFactory();

  private static java.util.List<String> _jspx_dependants;

  private org.glassfish.jsp.api.ResourceInjector _jspx_resourceInjector;

  public java.util.List<String> getDependants() {
    return _jspx_dependants;
  }

  public void _jspService(HttpServletRequest request, HttpServletResponse response)
        throws java.io.IOException, ServletException {

    PageContext pageContext = null;
    HttpSession session = null;
    ServletContext application = null;
    ServletConfig config = null;
    JspWriter out = null;
    Object page = this;
    JspWriter _jspx_out = null;
    PageContext _jspx_page_context = null;

    try {
      response.setContentType("text/html;charset=UTF-8");
      pageContext = _jspxFactory.getPageContext(this, request, response,
      			null, true, 8192, true);
      _jspx_page_context = pageContext;
      application = pageContext.getServletContext();
      config = pageContext.getServletConfig();
      session = pageContext.getSession();
      out = pageContext.getOut();
      _jspx_out = out;
      _jspx_resourceInjector = (org.glassfish.jsp.api.ResourceInjector) application.getAttribute("com.sun.appserv.jsp.resource.injector");

      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");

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
        
    } catch (Throwable t) {
      if (!(t instanceof SkipPageException)){
        out = _jspx_out;
        if (out != null && out.getBufferSize() != 0)
          out.clearBuffer();
        if (_jspx_page_context != null) _jspx_page_context.handlePageException(t);
        else throw new ServletException(t);
      }
    } finally {
      _jspxFactory.releasePageContext(_jspx_page_context);
    }
  }
}
