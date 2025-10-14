<%-- 
    Document   : logout
    Created on : 13-Sept-2025, 5:02:15 pm
    Author     : nagar
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        <%
        session.invalidate();
        response.sendRedirect("home.html");
        %>
        
    </body>
</html>
