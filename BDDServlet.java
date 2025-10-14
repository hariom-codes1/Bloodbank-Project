
package model;

import java.io.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.sql.*;
import db.DBConnector;

@WebServlet("/BDDServlet")
public class BDDServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest rq, HttpServletResponse rp) 
        throws ServletException, IOException {
        
        String name = rq.getParameter("donationDate");
        
        // Session se mobile number nikaalna
        HttpSession session = rq.getSession(false);
        String mobile = null;
        if (session != null) {
            mobile = (String) session.getAttribute("username");
        }

        PrintWriter out = rp.getWriter();
        rp.setContentType("text/html");

        if (mobile == null) {
            out.println("Session expired");
            return;
        }

        try  {
            Connection con = DBConnector.getConnection();
            PreparedStatement ps = con.prepareStatement(
                "UPDATE registration SET blooddonationdate = ? WHERE mobilenumber = ?");
            ps.setString(1, name);
            ps.setString(2, mobile);

            int i = ps.executeUpdate();
            if (i > 0) {
                rp.sendRedirect("afterBBD.jsp");
            } else {
                out.println("Registration update failed!");
            }

        } catch (Exception e) {
            out.println("Error: " + e.getMessage());
        }
    }
}
