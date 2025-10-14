<%-- 
    Document   : afterBBD
    Created on : 25-Sept-2025, 3:37:55 pm
    Author     : nagar
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Feedback Success</title>
  <style>
    body {
        
       background-image: url(bgcolor.jpg); 
      font-family: Arial, sans-serif;
    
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
    <h2> Your Blood Donation Date Updated</h2>
    <p>
      We truly appreciate the time you took to share your thoughts with us.  
      Your feedback helps us improve and serve you better.  
    </p>
    <div class="btn-group">
      <a href="home.html" class="btn">Go to Home</a>
      <!--<a href="login.html" class="btn">Login</a>-->
    </div>
  </div>

</body>
</html>
