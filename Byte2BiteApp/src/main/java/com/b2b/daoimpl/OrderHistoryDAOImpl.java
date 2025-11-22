package com.b2b.daoimpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.b2b.dao.OrderHistoryDAO;
import com.b2b.models.OrderHistoryModel;
import com.b2b.util.MyConnection;

public class OrderHistoryDAOImpl implements OrderHistoryDAO
{

	private Connection con;
	private PreparedStatement pstmt;
	private ResultSet rs;

	public OrderHistoryDAOImpl() 
	{
		try {
			con = MyConnection.reqConnection();
		} catch (ClassNotFoundException | SQLException e) {
			e.printStackTrace();
		}
	}
	
	@Override
	public List<OrderHistoryModel> fetchOrdersByUser(int userId) 
	{
		List<OrderHistoryModel> list = new ArrayList<OrderHistoryModel>();
		try
		{
			pstmt = con.prepareStatement("select * from orderhistory where userId = ?");
			pstmt.setInt(1, userId);
			rs = pstmt.executeQuery();
			
			while(rs.next())
			{
				OrderHistoryModel ohm = new OrderHistoryModel(rs.getInt("orderId"),rs.getInt("userId"),rs.getString("orderDate"),rs.getDouble("totalAmount"),rs.getString("status"));
				list.add(ohm);
			}
		}
		catch(Exception e)
		{
			e.printStackTrace();
		}
		return list;
	}

}
