package com.b2b.daoimpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.b2b.dao.UserDAO;
import com.b2b.models.UserModel;
import com.b2b.util.MyConnection;

public class UserDAOImpl implements UserDAO 
{
	private Connection con;
	private final static String ADD_USER = "insert into users(email,username,password,address,phonenumber) values(?,?,?,?,?)";
	private final static String GET_ALL_USER = "select * from users";
	private final static String GET_USER = "select * from users where email = ?";
	private final static String UPDATE_USER = "update users set email=?,username=?,password=?,address=?,phonenumber=? where id = ?";
	private final static String DELETE_USER = "delete from users where email = ?";
	
	
	public UserDAOImpl() 
	{
		try 
		{
			con = MyConnection.reqConnection();
		}
		catch (ClassNotFoundException | SQLException e) 
		{
			e.printStackTrace();
		}
	}

	@Override
	public boolean addUser(UserModel um) 
	{
		try
		{
			PreparedStatement pstmt = con.prepareStatement(ADD_USER);
			pstmt.setString(1, um.getEmail());
			pstmt.setString(2, um.getUsername());
			pstmt.setString(3, um.getPassword());
			pstmt.setString(4, um.getAddress());
			pstmt.setString(5, um.getPhonenumber());
			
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
	public List<UserModel> getAllUsers() 
	{
		List<UserModel> list = new ArrayList<UserModel>();
		try
		{
			PreparedStatement pstmt = con.prepareStatement(GET_ALL_USER);
			ResultSet rs = pstmt.executeQuery();
			
			while(rs.next())
			{
				UserModel um = new UserModel(rs.getInt("id"),rs.getString("email"),rs.getString("username"),rs.getString("password"),rs.getString("address"),rs.getString("phonenumber"));
				list.add(um);}
		}
		catch(Exception e)
		{
			e.printStackTrace();
		}
		return list;
	}

	@Override
	public UserModel getUser(String email) 
	{
		UserModel um = null;
		try
		{
			PreparedStatement pstmt = con.prepareStatement(GET_USER);
			pstmt.setString(1, email);
			ResultSet rs = pstmt.executeQuery();
			
			if(rs.next())
			{
				um = new UserModel(rs.getInt("id"),rs.getString("email"),rs.getString("username"),rs.getString("password"),rs.getString("address"),rs.getString("phonenumber"));			}
		}
		catch(Exception e)
		{
			e.printStackTrace();
		}
		return um;
	}

	@Override
	public boolean updateUser(UserModel um) 
	{
		try
		{
			PreparedStatement pstmt=con.prepareStatement(UPDATE_USER);
			pstmt.setString(1, um.getEmail());
			pstmt.setString(2, um.getUsername());
			pstmt.setString(3, um.getPassword());
			pstmt.setString(4, um.getAddress());
			pstmt.setString(5, um.getPhonenumber());
			pstmt.setInt(6, um.getId());
			int x = pstmt.executeUpdate();
			
			if(x != 0)
			{
				return true;
			}
		}
		catch (Exception e) {
			// TODO: handle exception
			e.printStackTrace();
		}
		return false;
	}

	@Override
	public boolean deleteUser(String email) 
	{
		try
		{
			PreparedStatement pstmt = con.prepareStatement(DELETE_USER);
			pstmt.setString(1, email);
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
