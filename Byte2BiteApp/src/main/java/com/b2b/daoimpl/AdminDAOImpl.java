package com.b2b.daoimpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.b2b.dao.AdminDAO;
import com.b2b.models.AdminModel;
import com.b2b.util.MyConnection;

public class AdminDAOImpl implements AdminDAO
{

	private static Connection con;

	static
	{
		try
		{
			con = MyConnection.reqConnection();
		}
		catch(Exception e)
		{
			e.printStackTrace();
		}
	}
	
	@Override
	public AdminModel getAdmin(String email) {
	    AdminModel am = null;
	    try {
	        PreparedStatement pstmt = con.prepareStatement("SELECT * FROM admins WHERE email = ?");
	        pstmt.setString(1, email);
	        ResultSet rs = pstmt.executeQuery();

	        if (rs.next()) {
	            am = new AdminModel();
	            am.setAdmin_id(rs.getInt("adminId"));   // ✅ include adminId
	            am.setUsername(rs.getString("username"));
	            am.setEmail(rs.getString("email"));
	            am.setPassword(rs.getString("password")); // ✅ password stored
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return am;
	}


	@Override
	public boolean addAdmin(AdminModel admin) 
	{
		try
		{
			PreparedStatement pstmt = con.prepareStatement("insert into admins(username,email,password) values (?,?,?)");
			pstmt.setString(1, admin.getUsername());
			pstmt.setString(2, admin.getEmail());
			pstmt.setString(3, admin.getPassword());
			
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

}
