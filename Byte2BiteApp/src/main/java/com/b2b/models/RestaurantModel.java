package com.b2b.models;

public class RestaurantModel 
{
	private int restaurantId;
	private String restaurantName;
	private int deliveryTime;
	private String cuisineType;
	private String address;
	private double ratings;
	private boolean isActive;
	private int adminId;
	private String imgagePath;
	
	public RestaurantModel() {
		// TODO Auto-generated constructor stub
	}

	public RestaurantModel(int restaurantId, String restaurantName, int deliveryTime, String cuisineType,
			String address, double ratings, boolean isActive, int adminId, String imgagePath) {
		super();
		this.restaurantId = restaurantId;
		this.restaurantName = restaurantName;
		this.deliveryTime = deliveryTime;
		this.cuisineType = cuisineType;
		this.address = address;
		this.ratings = ratings;
		this.isActive = isActive;
		this.adminId = adminId;
		this.imgagePath = imgagePath;
	}

	public RestaurantModel(String restaurantName, int deliveryTime, String cuisineType, String address, double ratings,
			int adminId, String imgagePath) {
		super();
		this.restaurantName = restaurantName;
		this.deliveryTime = deliveryTime;
		this.cuisineType = cuisineType;
		this.address = address;
		this.ratings = ratings;
		this.adminId = adminId;
		this.imgagePath = imgagePath;
	}

	public RestaurantModel(String restaurantName, int deliveryTime, String cuisineType, String address, double ratings,
			boolean isActive, int adminId, String imgagePath) {
		super();
		this.restaurantName = restaurantName;
		this.deliveryTime = deliveryTime;
		this.cuisineType = cuisineType;
		this.address = address;
		this.ratings = ratings;
		this.isActive = isActive;
		this.adminId = adminId;
		this.imgagePath = imgagePath;
	}

	public int getRestaurantId() {
		return restaurantId;
	}

	public void setRestaurantId(int restaurantId) {
		this.restaurantId = restaurantId;
	}

	public String getRestaurantName() {
		return restaurantName;
	}

	public void setRestaurantName(String restaurantName) {
		this.restaurantName = restaurantName;
	}

	public int getDeliveryTime() {
		return deliveryTime;
	}

	public void setDeliveryTime(int deliveryTime) {
		this.deliveryTime = deliveryTime;
	}

	public String getCuisineType() {
		return cuisineType;
	}

	public void setCuisineType(String cuisineType) {
		this.cuisineType = cuisineType;
	}

	public String getAddress() {
		return address;
	}

	public void setAddress(String address) {
		this.address = address;
	}

	public double getRatings() {
		return ratings;
	}

	public void setRatings(double ratings) {
		this.ratings = ratings;
	}

	public boolean isActive() {
		return isActive;
	}

	public void setActive(boolean isActive) {
		this.isActive = isActive;
	}

	public int getAdminId() {
		return adminId;
	}

	public void setAdminId(int adminId) {
		this.adminId = adminId;
	}

	public String getImgagePath() {
		return imgagePath;
	}

	public void setImgagePath(String imgagePath) {
		this.imgagePath = imgagePath;
	}
	
	
}
