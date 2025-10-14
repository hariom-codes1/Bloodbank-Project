<%-- 
    Document   : afterregister
    Created on : 25-Sept-2025, 3:09:17 pm
    Author     : nagar
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Donation Success</title>
  <style>
    body {
      font-family: Arial, sans-serif;
      /* background: linear-gradient(to right, #ff4d4d, #990000); */
      background-image: url(bgcolor.jpg);
      display: flex;
      justify-content: center;
      align-items: center;
      height: 100vh;
      margin: 0;
    }
    .success-container {
      background: #fff;
      padding: 30px 40px;
      border-radius: 15px;
      box-shadow: 0 8px 20px rgba(0,0,0,0.2);
      width: 500px;
      text-align: center;
    }
    .success-container h2 {
      color: #b30000;
      margin-bottom: 15px;
    }
    .success-container p {
      font-size: 16px;
      color: #333;
      margin-bottom: 25px;
      line-height: 1.6;
    }
    .btn-group {
      display: flex;
      justify-content: center;
      gap: 20px;
    }
    .btn {
      background: #b30000;
      color: white;
      padding: 12px 20px;
      border: none;
      border-radius: 8px;
      font-size: 16px;
      cursor: pointer;
      transition: 0.3s;
      text-decoration: none;
    }
    .btn:hover {
      background: #ff1a1a;
    }
  </style>
</head>
<body>

  <div class="success-container">
    <h2>jsp Thank You for Your Kindness!</h2>
    <p>
      Your Blood Donation Registration has been successfully completed.  
      ❤️ Your single donation can save multiple lives. ❤️  
      <br><br>
      Our team will connect with you very soon.
    </p>
    <div class="btn-group">
      <a href="login.html" class="btn">Login</a>
      <a href="home.html" class="btn">Go to Home</a>
    </div>
  </div>

</body>
</html>

