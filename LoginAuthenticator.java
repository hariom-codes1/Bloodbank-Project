
package model;

    import db.DBConnector;
    import java.sql.Connection;
    import java.sql.DriverManager;
    import java.sql.ResultSet;
    import java.sql.SQLException;
    import java.sql.Statement;
import javax.servlet.annotation.WebServlet;
/**
 *
 * @author nagar
 */
@WebServlet("/LoginAuthenticator")
public class LoginAuthenticator {
    public boolean isLogin(String username,String password)
    {
        String tablePassword="";
        
        try {
            Statement st= DBConnector.getStatement();
            String query="select password from registration where mobilenumber='"+username+"'";
//            System.out.println("Query = "+query);
            
            ResultSet rs=st.executeQuery(query);
            
            if(rs.next()){
             tablePassword=rs.getString(1);
            }
        } catch (SQLException e) {
            System.out.println(e);
        }
//         if(username!=null && password!=null && !username.trim().equals("")&& username.equalsIgnoreCase("hariom") && password.equals("1234"))
         if(username!=null && password!=null && !username.trim().equals("")&& password.equals(tablePassword))
         {
             return true;
         }
         return false;
    }
}
