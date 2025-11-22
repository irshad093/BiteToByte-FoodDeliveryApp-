package com.b2b.dao;

import com.b2b.models.Cart;

public interface ConfirmOrderDAO 
{
	public boolean placeOrder(int userId,int restaurantId,Cart cart,double total,String paymentMode);
	
}
