<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.b2b.models.*" %> 
<%@ page import="java.util.*" %> 
<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard - Byte to Bite</title>
    <style>
        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background-color: #F5F5F5;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }

        .container {
            background: white;
            padding: 60px 80px;
            border-radius: 15px;
            box-shadow: 0 6px 25px rgba(0,0,0,0.15);
            text-align: center;
            animation: pop 0.6s ease-out;
        }

        @keyframes pop {
            0% { transform: scale(0.8); opacity: 0; }
            100% { transform: scale(1); opacity: 1; }
        }

        h2 {
            color: #A30034;
            font-size: 30px;
            margin-bottom: 15px;
            font-weight: bold;
        }

        p {
            color: #555;
            font-size: 18px;
            margin-bottom: 30px;
        }

        .btn {
            display: inline-block;
            margin: 10px 15px;
            padding: 12px 30px;
            background-color: #A30034;
            color: white;
            text-decoration: none;
            border-radius: 8px;
            font-weight: bold;
            font-size: 17px;
            transition: all 0.3s ease;
            box-shadow: 0 4px 12px rgba(163, 0, 52, 0.2);
        }

        .btn:hover {
            background-color: #7a0026;
            transform: scale(1.05);
        }

        .btn.logout {
            background-color: #dc3545;
        }

        .btn.logout:hover {
            background-color: #b02a37;
        }

        .emoji {
            margin-right: 6px;
        }
    </style>
</head>
<body>

<% AdminModel admin =(AdminModel) session.getAttribute("admin"); %>

    <div class="container">
        <h2>Welcome, <%=admin.getUsername()%> Admin!</h2>
        <p>Choose an action:</p>

        <a href="addRestaurant.jsp" class="btn"><span class="emoji">➕</span>Add Restaurant</a>
        <a href="manageRestaurant.jsp" class="btn"><span class="emoji">📋</span>Manage Restaurants</a>
        <br>
        <a href="addMenu.jsp" class="btn"><span class="emoji">🍔</span>Add Menu Item</a>
        <a href="manageMenu.jsp" class="btn"><span class="emoji">📂</span>Manage Menu Items</a>
        <br><br>
        <a href="logoutServlet" class="btn logout"><span class="emoji">🚪</span>Logout</a>
    </div>

</body>
</html>
