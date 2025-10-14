<%-- 
    Document   : afterlogin
    Created on : 22-Sept-2025, 12:09:00?am
    Author     : nagar
--%>

<!DOCTYPE html>
<html>
<head>
    <title>Blood Donation Date</title>
    <style>
        body {
            font-family: Arial, sans-serif;
       background-image: url(bgcolor.jpg); 
            color: #333;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }
        .container {
            background: #fff;
            padding: 30px 40px;
            border-radius: 15px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.2);
            width: 400px;
            text-align: center;
        }
        h2 {
            color: #b30000;
            margin-bottom: 20px;
        }
        label {
            display: block;
            margin-bottom: 10px;
            font-weight: bold;
            color: #b30000;
        }
        input[type="date"] {
            width: 100%;
            padding: 10px;
            border: 2px solid #b30000;
            border-radius: 8px;
            outline: none;
            font-size: 14px;
        }
        input[type="submit"] {
            margin-top: 20px;
            background: #b30000;
            color: #fff;
            border: none;
            padding: 12px 20px;
            border-radius: 8px;
            cursor: pointer;
            font-size: 16px;
            transition: 0.3s;
        }
        input[type="submit"]:hover {
            background: #ff1a1a;
        }
        .button {
      width: 100%;
      background: #b30000;
      color: white;
      padding: 12px;
      border: none;
      border-radius: 8px;
      font-size: 16px;
      cursor: pointer;
      transition: 0.3s;
      margin: 10px;
    }
    .button:hover {
      background: #ff1a1a;
    }
    </style>
</head>
<body>
    <div class="container">
        <h2>Select Blood Donation Date</h2>
        <form action="BDDServlet" method="post">
            <label for="donationDate">Date of Blood Donation:</label>
            <input type="date" id="donationDate" name="donationDate" required>
            <input type="submit" value="Submit">
            <button class="button" ><a style="text-decoration: none;color: white;" href="logout.jsp">Logout </a></button>
            
        </form>
    </div>
</body>
</html>

