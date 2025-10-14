//package model;
//
///**
// *
// * @author nagar
// */
//
//import java.io.*;
//import javax.servlet.*;
//import javax.servlet.annotation.WebServlet;
//import javax.servlet.http.*;
//import java.sql.*;
//import db.DBConnector;
//
//
//
//
//@WebServlet("/FeedbackServlet")
//public class FeedbackServlet extends HttpServlet {
//
//    @Override
//    protected void doPost(HttpServletRequest rq, HttpServletResponse rp) 
//        throws ServletException, IOException {
//        
//       String name=rq.getParameter("name");
//       String mobile=rq.getParameter("mobile");
//       String address=rq.getParameter("address");
//
//      PrintWriter out = rp.getWriter();
//        rp.setContentType("text/html");
//
//        try (Connection con = DBConnector.getConnection()) {
//
//            PreparedStatement ps = con.prepareStatement(
//                "INSERT INTO feedback(name,mobilenumber,text) VALUES (?, ?, ?)");
//            ps.setString(1, name);
//            ps.setString(2,mobile);
//            ps.setString(3,address);
//
//
//            int i = ps.executeUpdate();
//            if (i > 0) {
//                rp.sendRedirect("afterfeedback.html");
//            } else {
//                out.println("Registration failed!");
//            }
//
//        } catch (Exception e) {
//            out.println("Error: " + e.getMessage());
//        }
//        
//    }
//}
package model;

import java.io.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.sql.*;
import db.DBConnector;

@WebServlet("/FeedbackServlet")
public class FeedbackServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest rq, HttpServletResponse rp) 
        throws ServletException, IOException {
        
        String name = rq.getParameter("name");
        String mobile = rq.getParameter("mobile");
        String address = rq.getParameter("address");

        rp.setContentType("text/html");

        try  {
            Connection con = DBConnector.getConnection();
            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO feedback(name, mobilenumber,text) VALUES (?, ?, ?)");
            ps.setString(1, name);
            ps.setString(2, mobile);
            ps.setString(3, address);

            int i = ps.executeUpdate();
            if (i > 0) {
                rp.sendRedirect("afterfeedback.jsp");
            } else {
                rp.getWriter().println("Feedback submission failed!");
            }

        } catch (Exception e) {
            e.printStackTrace(); // Console me full error
            rp.getWriter().println("Error: " + e.getMessage());
        }
    }
}

