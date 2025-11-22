package com.b2b.dao;

import java.util.List;

import com.b2b.models.ViewItems;

public interface OrderItemDAP {

	List<ViewItems> getItemsByOrderId(int orderId);
}
