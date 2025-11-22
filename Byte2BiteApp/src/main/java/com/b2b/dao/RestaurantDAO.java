package com.b2b.dao;

import java.util.List;

import com.b2b.models.RestaurantModel;

public interface RestaurantDAO 
{
	boolean addRestaurant(RestaurantModel restaurant);
    List<RestaurantModel> getAllRestaurants();
    RestaurantModel getRestaurantById(int restaurantId);
    List<RestaurantModel> getRestaurantByAdminId(int adminId);
    boolean updateRestaurant(RestaurantModel restaurant);
    boolean deleteRestaurant(int restaurantId);
    List<RestaurantModel> searchRestaurantsByName(String name);

}
