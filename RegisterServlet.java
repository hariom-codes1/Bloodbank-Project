package model;

/**
 *
 * @author nagar
 */

import java.io.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.sql.*;
import db.DBConnector;




@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest rq, HttpServletResponse rp) 
        throws ServletException, IOException {
        
       String name=rq.getParameter("name");
       String age=rq.getParameter("age");
       String password=rq.getParameter("password");
       String bloodgroup=rq.getParameter("bloodgroup");
       String healthid=rq.getParameter("healthid");
       String gender=rq.getParameter("gender");
       String mobile=rq.getParameter("mobile");
       String address=rq.getParameter("address");
       String pincode=rq.getParameter("pincode");
       
      PrintWriter out = rp.getWriter();
        rp.setContentType("text/html");

        try {
            Connection con = DBConnector.getConnection();
            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO registration(name, age,bloodgroup, password,healthid,gender,mobilenumber,address,pincode) VALUES (?, ?, ?,?,?,?,?,?,?)");
            ps.setString(1, name);
            ps.setString(2, age);
            ps.setString(3, bloodgroup);
            ps.setString(4, password);
            ps.setString(5, healthid);
            ps.setString(6,gender);
            ps.setString(7,mobile);
            ps.setString(8,address);
            ps.setString(9,pincode);
           

            int i = ps.executeUpdate();
            if (i > 0) {
                rp.sendRedirect("afterregister.jsp");
            } else {
                out.println("Registration failed!");
            }

        } catch (Exception e) {
            out.println("Error: " + e.getMessage());
        }        
    }
}
