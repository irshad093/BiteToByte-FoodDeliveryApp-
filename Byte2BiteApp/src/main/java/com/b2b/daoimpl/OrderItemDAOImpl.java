package com.b2b.daoimpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.b2b.dao.OrderItemDAP;
import com.b2b.models.ViewItems;
import com.b2b.util.MyConnection;



public class OrderItemDAOImpl implements OrderItemDAP{

	private Connection con;

	@Override
	public List<ViewItems> getItemsByOrderId(int orderId) {
		
		List<ViewItems> list = new ArrayList<ViewItems>();
		try
		{
			con = MyConnection.reqConnection();
			PreparedStatement pstmt = con.prepareStatement("select distinct m.itemName, ot.quantity, ot.itemTotal\r\n"
					+ "from menu m inner join orderitem ot\r\n"
					+ "on m.menuId = ot.menuId\r\n"
					+ "where orderId = ?");
			
			pstmt.setInt(1, orderId);
			ResultSet rs = pstmt.executeQuery();
			
			while(rs.next())
			{
				ViewItems item=new ViewItems(rs.getString("itemName"), rs.getInt("quantity"), rs.getDouble("itemTotal"));
				list.add(item);
			}
			
		}
		catch (Exception e) {
			e.printStackTrace();
		}
		return list;
	}

}
