package com.b2b.daoimpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.b2b.dao.RestaurantDAO;
import com.b2b.models.RestaurantModel;
import com.b2b.util.MyConnection;

public class RestaurantDAOImpl implements RestaurantDAO
{
	
	private Connection con;

    private final static String ADD_RESTAURANT = 
        "INSERT INTO Restaurant(restaurantName, deliveryTime, cuisineType, address, ratings, isActive, adminId, imgPath) VALUES(?,?,?,?,?,?,?,?)";
    private final static String GET_ALL_RESTAURANTS = "SELECT * FROM Restaurant";
    private final static String GET_RESTAURANT_BY_ID = "SELECT * FROM Restaurant WHERE restaurantId = ?";
    private final static String GET_RESTAURANTS_BY_ADMINID = "SELECT * FROM Restaurant WHERE adminId = ?";
    private final static String UPDATE_RESTAURANT = 
        "UPDATE Restaurant SET restaurantName=?, deliveryTime=?, cuisineType=?, address=?, ratings=?, isActive=?, adminId=?, imgPath=? WHERE restaurantId=?";
    private final static String DELETE_RESTAURANT = "DELETE FROM Restaurant WHERE restaurantId = ?";
    private final static String SEARCH_RESTAURANTS_BY_NAME = "SELECT * FROM Restaurant WHERE restaurantName LIKE ?";

    public RestaurantDAOImpl() {
        try {
            con = MyConnection.reqConnection();
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
    }

	@Override
	public boolean addRestaurant(RestaurantModel restaurant) 
	{
		try
		{
			PreparedStatement pstmt = con.prepareStatement(ADD_RESTAURANT);
			pstmt.setString(1, restaurant.getRestaurantName());
			pstmt.setInt(2, restaurant.getDeliveryTime());
			pstmt.setString(3, restaurant.getCuisineType());
			pstmt.setString(4, restaurant.getAddress());
			pstmt.setDouble(5, restaurant.getRatings());
			pstmt.setBoolean(6, true);
			pstmt.setInt(7, restaurant.getAdminId());
			pstmt.setString(8, restaurant.getImgagePath());
			
			int x = pstmt.executeUpdate();
			if(x != 0)
			{
				return true;
			}
		}
		catch (Exception e) 
		{
			e.printStackTrace();
		}
		return false;
	}

	@Override
	public List<RestaurantModel> getAllRestaurants() 
	{
		List<RestaurantModel> list = new ArrayList<RestaurantModel>();
		try
		{
			PreparedStatement pstmt = con.prepareStatement(GET_ALL_RESTAURANTS);
			ResultSet rs = pstmt.executeQuery();
			
			while(rs.next())
			{
				RestaurantModel restaurant = new RestaurantModel(
						rs.getInt("restaurantId"),
	                    rs.getString("restaurantName"),
	                    rs.getInt("deliveryTime"),
	                    rs.getString("cuisineType"),
	                    rs.getString("address"),
	                    rs.getFloat("ratings"),
	                    rs.getBoolean("isActive"),
	                    rs.getInt("adminId"),
	                    rs.getString("imgPath"));
				list.add(restaurant);
			}
		}
		catch (Exception e) 
		{
			e.printStackTrace();
		}
		return list;
	}
	
	
	@Override
	public List<RestaurantModel> getRestaurantByAdminId(int adminId) 
	{
		List<RestaurantModel> list = new ArrayList<RestaurantModel>();
		try
		{
			PreparedStatement pstmt = con.prepareStatement(GET_RESTAURANTS_BY_ADMINID);
			pstmt.setInt(1, adminId);
			
			ResultSet rs = pstmt.executeQuery();
			
			while(rs.next())
			{
				RestaurantModel Restraunt = new RestaurantModel(
						 rs.getInt("restaurantId"),
			                rs.getString("restaurantName"),
			                rs.getInt("deliveryTime"),
			                rs.getString("cuisineType"),
			                rs.getString("address"),
			                rs.getFloat("ratings"),
			                rs.getBoolean("isActive"),
			                rs.getInt("adminId"),
			                rs.getString("imgPath"));
				list.add(Restraunt);
			}
			
		}
		catch(Exception e)
		{
			e.printStackTrace();
		}
		return list;
	}

	
	
	@Override
	public RestaurantModel getRestaurantById(int restaurantId) {
		// TODO Auto-generated method stub
		return null;
	}

	@Override
	public boolean updateRestaurant(RestaurantModel restaurant) {
		// TODO Auto-generated method stub
		return false;
	}

	@Override
	public boolean deleteRestaurant(int restaurantId) {
		// TODO Auto-generated method stub
		return false;
	}

	@Override
	public List<RestaurantModel> searchRestaurantsByName(String name) {
		// TODO Auto-generated method stub
		return null;
	}


}
