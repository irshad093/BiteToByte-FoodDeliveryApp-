<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="com.b2b.models.AdminModel" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Add Restaurant - Byte2Bite</title>
<style>
    body {
        margin: 0;
        font-family: 'Segoe UI', Arial, sans-serif;
        background-color: #f9f9f9;
        height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
    }

    .container {
        width: 90%;
        max-width: 1000px;
        display: grid;
        grid-template-columns: 1fr 1fr;
        background: #fff;
        border-radius: 12px;
        box-shadow: 0px 6px 18px rgba(0,0,0,0.2);
        overflow: hidden;
    }

    /* Left side - Form */
    .form-box {
        padding: 40px;
    }

    .form-box h2 {
        text-align: center;
        margin-bottom: 20px;
        color: #A30034;
        font-size: 26px;
    }

    table {
        width: 100%;
        border-spacing: 12px;
    }

    td {
        font-size: 16px;
        color: #333;
    }

    input[type="text"] {
        width: 100%;
        padding: 12px;
        border: 1px solid #ddd;
        border-radius: 6px;
        font-size: 14px;
        transition: all 0.3s ease;
    }

    input[type="text"]:focus {
        border-color: #A30034;
        box-shadow: 0 0 5px rgba(163, 0, 52, 0.3);
        outline: none;
    }

    input[type="submit"] {
        width: 100%;
        padding: 12px;
        margin-top: 15px;
        background-color: #A30034;
        color: #fff;
        font-size: 16px;
        font-weight: bold;
        border: none;
        border-radius: 6px;
        cursor: pointer;
        transition: 0.3s;
    }

    input[type="submit"]:hover {
        background-color: #820028;
        transform: scale(1.03);
    }

    /* Right side - image */
    .image-box {
        background: url("https://cdn-icons-png.flaticon.com/512/857/857681.png") no-repeat center;
        background-size: 60%;
        background-color: #fbeaec;
    }

    @media (max-width: 768px) {
        .container {
            grid-template-columns: 1fr;
        }
        .image-box {
            height: 200px;
        }
    }
</style>
</head>
<body>

<%
    com.b2b.models.AdminModel admin = (com.b2b.models.AdminModel) session.getAttribute("admin"); 
    if (admin != null) {
%>

    <div class="container">
        <!-- Form Section -->
        <div class="form-box">
            <h2>Add Restaurant</h2>
            <form action="addRestaurantServlet">
                <table>
                    <tr>
                        <td>Restaurant Name</td>
                        <td><input type="text" name="restaurantName" required></td>
                    </tr>
                    <tr>
                        <td>Delivery Time</td>
                        <td><input type="text" name="deliveryTime" required></td>
                    </tr>
                    <tr>
                        <td>Cuisine Type</td>
                        <td><input type="text" name="cuisineType" required></td>
                    </tr>
                    <tr>
                        <td>Address</td>
                        <td><input type="text" name="address" required></td>
                    </tr>
                    <tr>
                        <td>Ratings</td>
                        <td><input type="text" name="ratings" required></td>
                    </tr>
                    <tr>
                        <td>Image URL</td>
                        <td><input type="text" name="imgPath" placeholder="Enter image URL"></td>
                    </tr>
                </table>
                <input type="submit" value="Register">
            </form>
        </div>

        <!-- Right Side Image -->
        <div class="image-box"></div>
    </div>

<%
    } else {
%>
    <h3 style="color: #A30034;">Unauthorized Access. Please login as Admin.</h3>
<%
    }
%>

</body>
</html>
