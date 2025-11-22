package com.b2b.daoimpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.b2b.dao.MenuDAO;
import com.b2b.models.MenuModel;
import com.b2b.util.MyConnection;

public class MenuDAOImpl implements MenuDAO
{
	private final static String GET_MENU_ON_REST_ID= "select * from menu where restaurantId = ?";
	private final static String GET_ITEM_ON_MENU_ID= "select * from menu where menuId = ?";
	private final static String ADD_MENU_ITEM = "insert into menu(restaurantId,itemName,price,description,isAvailable,imgPath) values(?,?,?,?,?,?)";
	private static Connection con;

	static  
	{
		try {
			con = MyConnection.reqConnection();
		} catch (ClassNotFoundException | SQLException e) {
			e.printStackTrace();
		}
	}
	
	@Override
	public boolean addMenuItem(MenuModel item)
	{
		try
		{
			PreparedStatement pstmt = con.prepareStatement(ADD_MENU_ITEM);
			pstmt.setInt(1, item.getRestaurantId());
			pstmt.setString(2, item.getItemName());
			pstmt.setDouble(3, item.getPrice());
			pstmt.setString(4, item.getDescription());
			pstmt.setInt(5, item.getIsAvailable());
			pstmt.setString(6, item.getImagePath());
			
			int x = pstmt.executeUpdate();
			if(x != 0)
			{
				return true;
			}
		}
		catch(Exception e)
		{
			e.printStackTrace();
		}
		return false;
	}
	
	
	@Override
	public List<MenuModel> getMenuOnRestId(int restaurantId) 
	{
		List<MenuModel> list = new ArrayList<MenuModel>();
		try
		{
			PreparedStatement pstmt=con.prepareStatement(GET_MENU_ON_REST_ID);
			pstmt.setInt(1, restaurantId);
			
			ResultSet rs = pstmt.executeQuery();
			
			while(rs.next())
			{
				MenuModel mm = new MenuModel();
				mm.setMenuId(rs.getInt("menuId"));
				mm.setRestaurantId(rs.getInt("restaurantId"));
				mm.setItemName(rs.getString("itemName"));
				mm.setPrice(rs.getDouble("price"));
				mm.setDescription(rs.getString("description"));
				mm.setAvailable(Integer.parseInt(rs.getString("isAvailable")));
				mm.setImagePath(rs.getString("imgPath"));
				list.add(mm);
				
			}
		}
		catch(Exception e)
		{
			e.printStackTrace();
		}
		return list;
		
	}


	@Override
	public MenuModel getItemByMenuId(int itemId) 
	{
		MenuModel mm = null;
		try
		{
			PreparedStatement pstmt = con.prepareStatement(GET_ITEM_ON_MENU_ID);
			pstmt.setInt(1, itemId);
			ResultSet rs = pstmt.executeQuery();
			
			if(rs.next())
			{
				mm = new MenuModel(
					rs.getInt("menuId"),
					rs.getInt("restaurantId"),
					rs.getString("itemName"),
					rs.getDouble("price"),
					rs.getString("description"),
					rs.getInt("isAvailable"),
					rs.getString("imgPath")
						);
			}
		}
		catch(Exception e)
		{
			e.printStackTrace();
		}
		return mm;
	}

}










