<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Order Placed - B2B</title>
<style>
    body {
        margin: 0;
        padding: 0;
        height: 100vh;
        background-color: #F5F5F5;
        font-family: 'Segoe UI', Arial, sans-serif;
        display: flex;
        justify-content: center;
        align-items: center;
    }

    .success-box {
        background: white;
        padding: 60px 100px;
        border-radius: 15px;
        box-shadow: 0 6px 25px rgba(0,0,0,0.15);
        text-align: center;
        animation: pop 0.6s ease-out;
    }

    @keyframes pop {
        0% { transform: scale(0.8); opacity: 0; }
        100% { transform: scale(1); opacity: 1; }
    }

    .checkmark {
        width: 80px;
        height: 80px;
        animation: blink 1.2s infinite alternate;
    }

    @keyframes blink {
        0% { opacity: 1; transform: scale(1); }
        100% { opacity: 0.5; transform: scale(1.1); }
    }

    h3 {
        color: #A30034;
        font-size: 28px;
        margin: 20px 0;
        font-weight: bold;
    }

    .btn {
        margin-top: 25px;
        padding: 12px 35px;
        font-size: 18px;
        font-weight: bold;
        color: white;
        background-color: #A30034;
        border: none;
        border-radius: 8px;
        cursor: pointer;
        transition: all 0.3s ease;
        text-decoration: none;
        display: inline-block;
    }

    .btn:hover {
        background-color: #7a0026;
    }
</style>
</head>
<body>

    <div class="success-box">
        <img class="checkmark" src="https://cdn-icons-png.flaticon.com/128/15617/15617592.png" alt="Success Icon">
        <h3>Order Placed Successfully!</h3>
        <a href="home.jsp" class="btn">Back to Home</a>
    </div>

</body>
</html>
