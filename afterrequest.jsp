<%@ page import="java.sql.*" %>
<%@ page import="db.DBConnector" %>
<%@page import="model.LoginAuthenticator" %>

<html>
<head>
    <title>Database Data</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #fff5f5;
            margin: 0;
            padding: 20px;
        }
        h2 {
            text-align: center;
            color: #b30000;
        }
        table {
            width: 80%;
            margin: 20px auto;
            border-collapse: collapse;
            background: #ffffff;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
            border-radius: 8px;
            overflow: hidden;
        }
        th, td {
            padding: 12px 15px;
            text-align: center;
            border-bottom: 1px solid #ddd;
        }
        th {
            background: #e60000;
            color: white;
            text-transform: uppercase;
        }
        tr:nth-child(even) {
            background: #ffe5e5;
        }
        tr:hover {
            background: #ffcccc;
        }
    </style>
</head>
<body>
    <h2>Registration Data</h2>
    <table>
        <tr>
            <th>Name</th>
            <th>Age</th>
            <th>Blood Group</th>
            <th>Mobile</th>
            <th>Gender</th>
            <th>Address</th>
            <th>Pincode</th>
            <th>Last Date of Donation</th>
            
        </tr>
        <%
    String blood = (String)request.getAttribute("bloodgroup");
    String compatible = "";

    // Compatible blood groups define karna
    switch(blood) {
        case "A+":
            compatible = "'A+','A-','O+','O-'";
            break;
        case "A-":
            compatible = "'A-','O-'";
            break;
        case "B+":
            compatible = "'B+','B-','O+','O-'";
            break;
        case "B-":
            compatible = "'B-','O-'";
            break;
        case "AB+":
            compatible = "'A+','A-','B+','B-','AB+','AB-','O+','O-'";
            break;
        case "AB-":
            compatible = "'A-','B-','AB-','O-'";
            break;
        case "O+":
            compatible = "'O+','O-'";
            break;
        case "O-":
            compatible = "'O-'";
            break;
    }

    try{ Connection con = DBConnector.getConnection();
         Statement st = con.createStatement();
         ResultSet rs = st.executeQuery(
             "SELECT name, age, bloodgroup, mobilenumber, gender, address, pincode,blooddonationdate " +
             "FROM registration WHERE bloodgroup IN (" + compatible + ")"
             );

        while (rs.next()) {
%>
<tr>
    <td><%= rs.getString("name") %></td>
    <td><%= rs.getInt("age") %></td>
    <td><%= rs.getString("bloodgroup") %></td>
    <td><%= rs.getString("mobilenumber") %></td>
    <td><%= rs.getString("gender") %></td>
    <td><%= rs.getString("address") %></td>
    <td><%= rs.getString("pincode") %></td>
    <td><%= rs.getString("blooddonationdate") %></td>
    
</tr>
<%
        }
    } catch (Exception e) {
        out.println("Error: " + e.getMessage());
    }
%>

    </table>
<h2><a href="home.html">Go TO Home</a></h2>
</body>
</html>

