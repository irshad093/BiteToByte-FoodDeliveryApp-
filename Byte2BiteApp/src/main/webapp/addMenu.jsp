<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="com.b2b.models.RestaurantModel, java.util.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Add Menu Item - Byte2Bite</title>
<style>
    body {
        margin: 0;
        font-family: Arial, sans-serif;
        background-color: #f9f9f9;
        height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
    }

    .container {
        width: 70%;
        max-width: 850px;
        display: grid;
        grid-template-columns: 1fr 1fr;
        background: #fff;
        border-radius: 12px;
        box-shadow: 0px 6px 18px rgba(0,0,0,0.2);
        overflow: hidden;
    }

    /* Left side - image box */
    .image-box {
        background: url("https://cdn-icons-png.flaticon.com/128/1721/1721465.png") no-repeat center;
        background-size: 50%;
        background-color: #fbeaec;
    }

    /* Right side - form */
    .form-box {
        padding: 40px;
    }

    .form-box h2 {
        text-align: center;
        margin-bottom: 25px;
        color: #A30034;
    }

    .form-box table {
        width: 100%;
    }

    .form-box td {
        padding: 10px 5px;
        font-size: 14px;
        color: #333;
    }

    .form-box input[type="text"],
    .form-box input[type="number"],
    .form-box select {
        width: 100%;
        padding: 12px;
        border: 1px solid #ddd;
        border-radius: 6px;
        font-size: 14px;
    }

    .form-box input[type="submit"] {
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

    .form-box input[type="submit"]:hover {
        background-color: #820028;
    }
</style>
</head>

<body>
    <div class="container">
        <!-- Left side - Image -->
        <div class="image-box"></div>

        <!-- Right side - Form -->
        <div class="form-box">
            <h2>Add Menu Item</h2>

            <%
                List<RestaurantModel> restaurants = (List<RestaurantModel>) session.getAttribute("adminRestaurants");
            %>

            <form action="addMenuServlet" method="post">
                <table>
                    <tr>
                        <td>Select Restaurant</td>
                        <td>
                            <select name="restaurantId" required>
                                <option value="">-- Select Restaurant --</option>
                                <%
                                    if (restaurants != null && !restaurants.isEmpty()) {
                                        for (RestaurantModel restaurant : restaurants) {
                                %>
                                    <option value="<%= restaurant.getRestaurantId() %>">
                                        <%= restaurant.getRestaurantName() %>
                                    </option>
                                <%
                                        }
                                    } else {
                                %>
                                    <option disabled>No restaurants available</option>
                                <%
                                    }
                                %>
                            </select>
                        </td>
                    </tr>
                    <tr><td>Item Name</td><td><input type="text" name="itemName" required></td></tr>
                    <tr><td>Price</td><td><input type="number" step="0.01" name="price" required></td></tr>
                    <tr><td>Description</td><td><input type="text" name="description"></td></tr>
                    <tr><td>Image Path</td><td><input type="text" name="imgPath"></td></tr>
                </table>

                <input type="hidden" name="isActive" value="1">
                <input type="submit" value="Add Menu Item">
            </form>
        </div>
    </div>
</body>
</html>
