package org.apache.jsp;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.jsp.*;
import java.sql.*;
import javax.sql.*;

public final class ENotificationview_jsp extends org.apache.jasper.runtime.HttpJspBase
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
      out.write("<!DOCTYPE html>\n");
      out.write("<html>\n");
      out.write("    <head>\n");
      out.write("        <meta http-equiv=\"Content-Type\" content=\"text/html; charset=UTF-8\">\n");
      out.write("        <link rel=\"stylesheet\" href=\"css/userview.css\">\n");
      out.write("        <title>Electrician Notification View Page </title>\n");
      out.write("    </head>\n");
      out.write("    <body>\n");
      out.write("        <h1 align=\"center\"><u><b> Feedback , Complaints , User Experience</b></u></h1>\n");
      out.write("        <div class=\"hero_area\">\n");
      out.write("<div class=\"navbar\">\n");
      out.write("              <ul class=\"navbar-nav  \">\n");
      out.write("                <li class=\"nav-item active\">\n");
      out.write("                  <a class=\"nav-link\" href=\"index.html\">Home <span class=\"sr-only\">(current)</span></a>\n");
      out.write("                </li>\n");
      out.write("                          \n");
      out.write("                  <li class=\"nav-item\">\n");
      out.write("                  <a class=\"nav-link\" href=\"signinElec.html\"> Logout</a>\n");
      out.write("                </li>\n");
      out.write("              </ul>\n");
      out.write("            </div>\n");
      out.write("        </div> \n");
      out.write("       \n");
      out.write("                    \n");
      out.write("                        ");

                         try
                         {
                             String pname=(String)session.getAttribute("electname");
                             Class.forName("com.mysql.jdbc.Driver");
                             Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/handypro", "root", "root");
                             PreparedStatement ps=con.prepareStatement("select * from notification where category='electrician' and personName=?");
                             ps.setString(1,pname);
                             ResultSet result=ps.executeQuery();
                             
      out.write("\n");
      out.write("                             <table align=\"center\" border=\"3\" width=\"500\">\n");
      out.write("                                 <tr>\n");
      out.write("                                     <td align=\"center\">NAME</td>\n");
      out.write("                                     <td align=\"center\">EMAIL</td>\n");
      out.write("                                     <td align=\"center\">CATEGORY</td>\n");
      out.write("                                     <td align=\"center\">FEEDBACK</td>\n");
      out.write("                                     <td align=\"center\">READ</td>\n");
      out.write("                                </tr>\n");
      out.write("                             \n");
      out.write("                             \n");
      out.write("                             ");

                             while(result.next())
                             {  
                                 
                                 String name=result.getString(1);
                                 String email=result.getString(2);
                                 String cat=result.getString(3);
                                 String feed=result.getString(5);
                                 

                                 
      out.write("\n");
      out.write("                                 <tr>\n");
      out.write("                          \n");
      out.write("                                     <td align=\"center\">");
      out.print(name);
      out.write("</td>\n");
      out.write("                                     <td align=\"center\">");
      out.print(email);
      out.write("</td>\n");
      out.write("                                     <td align=\"center\">");
      out.print(cat);
      out.write("</td>\n");
      out.write("                                     <td align=\"center\">");
      out.print(feed);
      out.write("</td>\n");
      out.write("                                     \n");
      out.write("                                     <td align=\"center\"><a href=\"read.jsp?");
      out.print(name);
      out.write("\">Mark as Read</a></td>\n");
      out.write("                                 </tr>\n");
      out.write("                                 \n");
      out.write("                                 ");

                             }
                             
      out.write("\n");
      out.write("                                 </table>\n");
      out.write("                                 ");

                             result.close();
                             ps.close();
                             con.close();
                         }
                         catch(Exception ex)
                         {
                             ex.printStackTrace();
                         }


                            
      out.write("\n");
      out.write("                          \n");
      out.write("                    </h2>\n");
      out.write("\n");
      out.write("    </body>\n");
      out.write("</html>\n");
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
