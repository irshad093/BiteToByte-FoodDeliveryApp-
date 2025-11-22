<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Byte2Bite - Role Selection</title>
<style>
    body {
        margin: 0;
        padding: 0;
        height: 100vh;
        font-family: 'Segoe UI', Arial, sans-serif;
        display: flex;
        justify-content: center;
        align-items: center;
        background: #f5f5f5; /* keep theme background */
        position: relative;
        overflow: hidden;
    }

    /* Watermark image */
    body::before {
        content: "";
        position: absolute;
        top: 50%;
        left: 50%;
        transform: translate(-50%, -50%);
        background: url("images/logo.png") no-repeat center center;
        background-size: 900px auto;   /* <--- This controls size */
        opacity: 0.2;                /* <--- This makes it light */
        width: 100%;
        height: 100%;
        z-index: 0;
        pointer-events: none; /* don’t block clicks */
    }

    .overlay {
        background: rgba(255, 255, 255, 0.8);
        padding: 50px;
        border-radius: 15px;
        box-shadow: 0 6px 20px rgba(0,0,0,0.15);
        text-align: center;
        z-index: 1;
        position: relative;
    }

    h1 {
        color: #A30034;
        margin-bottom: 40px;
        font-size: 28px;
        font-weight: bold;
    }

    .role-btn {
        display: inline-block;
        margin: 15px;
        padding: 15px 40px;
        font-size: 18px;
        font-weight: bold;
        border-radius: 8px;
        border: none;
        cursor: pointer;
        transition: all 0.3s ease;
        text-decoration: none;
    }

    .user-btn {
        background: #A30034;
        color: white;
    }

    .user-btn:hover {
        background: #7a0026;
    }

    .admin-btn {
        background: #333;
        color: white;
    }

    .admin-btn:hover {
        background: #000;
    }
</style>

</head>
<body>

<div class="overlay">
    <h1>Welcome to Byte2Bite</h1>
    <a href="index.jsp" class="role-btn user-btn">User</a>
    <a href="adminIndex.jsp" class="role-btn admin-btn">Admin</a>
</div>

</body>
</html>
