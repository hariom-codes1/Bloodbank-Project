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




@WebServlet("/RequestServlet")
public class RequestServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest rq, HttpServletResponse rp) 
        throws ServletException, IOException {
        
       String name=rq.getParameter("name");
       String age=rq.getParameter("age");
//     String password=rq.getParameter("password");
       String bloodgroup=rq.getParameter("bloodgroup");
       String healthid=rq.getParameter("healthid");
       String gender=rq.getParameter("gender");
       String mobile=rq.getParameter("mobile");
       String address=rq.getParameter("address");
       String pincode=rq.getParameter("pincode");
      PrintWriter out = rp.getWriter();
        rp.setContentType("text/html");
        
        //abhi likha he
//        LoginServlet login1=new LoginServlet();
//        boolean logi = login1.isLogin(bloodgroup);
        //Request.setAttribute("bloodgroup",bloodgroup);
        //experiment
       


        
        rq.setAttribute("bloodgroup", bloodgroup);

        // Forward to JSP
//        RequestDispatcher rd = rq.getRequestDispatcher("afterrequest.jsp");
//        rd.forward(rq, rp);
//HttpSession session = rq.getSession();
//session.setAttribute("username", bloodgroup);
//
//// redirect kar do dusre servlet pe
//rp.sendRedirect("LoginServlet");

                

        try{ 
            Connection con = DBConnector.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO request(name, age,bloodgroup,healthid,gender,mobilenumber,address,pincode) VALUES (?,?,?,?,?,?,?,?)");
            ps.setString(1, name);
            ps.setString(2, age);
            ps.setString(3, bloodgroup);
//            ps.setString(4, password);
            ps.setString(4, healthid);
            ps.setString(5,gender);
            ps.setString(6,mobile);
            ps.setString(7,address);
            ps.setString(8,pincode);

            int i = ps.executeUpdate();
            if (i > 0) {
                RequestDispatcher rd = rq.getRequestDispatcher("afterrequest.jsp");
        rd.forward(rq, rp);
//                rp.sendRedirect("afterrequest.jsp");
            } else {
                out.println("Registration failed!");
            }

        } catch (Exception e) {
            out.println("Error: " + e.getMessage());
        }
        
    }
}
