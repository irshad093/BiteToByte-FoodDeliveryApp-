<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="com.b2b.models.RestaurantModel" %> 
<%@ page import="java.util.*" %> 
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Manage Restaurants</title>
</head>
<body>

	<%
    List<RestaurantModel> restaurants = (List<RestaurantModel>)session.getAttribute("adminRestaurants");
    if (restaurants != null && !restaurants.isEmpty()) {
%>
        <table border="2px">
            <% for (RestaurantModel restaurant : restaurants) { %>
                <tr>
                	<td><%=restaurant.getRestaurantId()%></td>
                    <td><%=restaurant.getRestaurantName()%></td>
                    <td><%=restaurant.getDeliveryTime()%></td>
                    <td><%=restaurant.getCuisineType()%></td>
                    <td><%=restaurant.getAddress()%></td>
                    <td><%= String.format("%.1f", restaurant.getRatings()) %></td>

                </tr>
            <% } %>
        </table>
<%
    } else {
%>
        <p>No restaurants found for this admin.</p>
<%
    }
%>





























</body>
</html>