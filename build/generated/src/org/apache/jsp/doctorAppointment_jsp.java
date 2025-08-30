package org.apache.jsp;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.jsp.*;

public final class doctorAppointment_jsp extends org.apache.jasper.runtime.HttpJspBase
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
      response.setContentType("text/html");
      pageContext = _jspxFactory.getPageContext(this, request, response,
      			null, true, 8192, true);
      _jspx_page_context = pageContext;
      application = pageContext.getServletContext();
      config = pageContext.getServletConfig();
      session = pageContext.getSession();
      out = pageContext.getOut();
      _jspx_out = out;
      _jspx_resourceInjector = (org.glassfish.jsp.api.ResourceInjector) application.getAttribute("com.sun.appserv.jsp.resource.injector");

      out.write("<!DOCTYPE html>\n");
      out.write("<html lang=\"en\">\n");
      out.write("<head>\n");
      out.write("    <meta charset=\"UTF-8\">\n");
      out.write("    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n");
      out.write("    <title>Appointment form</title>\n");
      out.write("    <link rel=\"stylesheet\" href=\"css/signin.css\">\n");
      out.write("</head>\n");
      out.write("<body>\n");
      out.write("    <div class=\"sign-up\">\n");
      out.write("        <h2>\n");
      out.write("          Register\n");
      out.write("        </h2>\n");
      out.write("      </div>\n");
      out.write("      <form action=\"doctorappointment.jsp\" method=\"post\">\n");
      out.write("          <div class=\"navbar\">\n");
      out.write("              <ul class=\"navbar-nav  \">\n");
      out.write("                <li class=\"nav-item active\">\n");
      out.write("                  <a class=\"nav-link\" href=\"index.html\">Home <span class=\"sr-only\">(current)</span></a>\n");
      out.write("                </li>\n");
      out.write("              </ul>\n");
      out.write("           </div>\n");
      out.write("         <p align=\"center\">Patient Information</p> \n");
      out.write("         <div class=\"register\">Name\n");
      out.write("          <input type=\"text\" name=\"name\" placeholder=\"Name\" required/>\n");
      out.write("        </div>\n");
      out.write("        <div class=\"register\">Date of Birth\n");
      out.write("            <input type=\"date\"  name=\"dob\" placeholder=\"date of birth\" required/>\n");
      out.write("          </div>\n");
      out.write("          <div class=\"register\">Gender\n");
      out.write("              <select name=\"gender\">\n");
      out.write("                  <option>Female</option>\n");
      out.write("                  <option>Male</option>\n");
      out.write("                  <option>Others</option>\n");
      out.write("              </select>\n");
      out.write("        </div>\n");
      out.write("       <p align=\"center\">Contact Information</p> \n");
      out.write("         <div class=\"register\">Address\n");
      out.write("          <input type=\"text\" name=\"address\" placeholder=\"Address\" required/>\n");
      out.write("        </div>\n");
      out.write("        <div class=\"register\">Phone Number\n");
      out.write("            <input type=\"text\"  name=\"phno\" placeholder=\"Phone Number\" required/>\n");
      out.write("          </div>\n");
      out.write("        <div class=\"register\">Email\n");
      out.write("            <input type=\"text\"  name=\"email\" placeholder=\"Email ID\" required/>\n");
      out.write("          </div>\n");
      out.write("      <p align=\"center\">Medical Information</p> \n");
      out.write("         <div class=\"register\">Medical History\n");
      out.write("             <textarea rows=\"5\" name=\"history\" col=\"19\" placeholder=\"Enter your medical History\" required/></textarea>\n");
      out.write("        </div>\n");
      out.write("        <div class=\"register\">Do you have any kind of Allergies?\n");
      out.write("              <select name=\"allergies\">\n");
      out.write("                  <option>yes</option>\n");
      out.write("                  <option>no</option>\n");
      out.write("                  \n");
      out.write("              </select>\n");
      out.write("        </div>\n");
      out.write("        <div class=\"register\">Are you taking medication from any other physician?\n");
      out.write("              <select name=\"medication\">\n");
      out.write("                  <option>yes</option>\n");
      out.write("                  <option>no</option>\n");
      out.write("              </select>\n");
      out.write("        </div>\n");
      out.write("         <div class=\"register\">Is it related to your family disease?\n");
      out.write("              <select name=\"familydisease\">\n");
      out.write("                  <option>yes</option>\n");
      out.write("                  <option>no</option>\n");
      out.write("                  \n");
      out.write("              </select>\n");
      out.write("        </div>\n");
      out.write("        <div class=\"register\"> \n");
      out.write("          <input type=\"submit\" value=\"Register\" placeholder=\"submit\" />\n");
      out.write("        </div>\n");
      out.write("      </form>\n");
      out.write("</body>\n");
      out.write("</html>");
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
