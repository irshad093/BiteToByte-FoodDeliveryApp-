package com.b2b.dao;

import java.util.List;

import com.b2b.models.OrderHistoryModel;

public interface OrderHistoryDAO {

	List<OrderHistoryModel> fetchOrdersByUser(int userId);
}
