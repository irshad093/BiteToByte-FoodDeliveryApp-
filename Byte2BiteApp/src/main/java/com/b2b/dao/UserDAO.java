package com.b2b.dao;

import java.util.List;

import com.b2b.models.UserModel;

public interface UserDAO 
{
	boolean addUser(UserModel um);
	List<UserModel> getAllUsers();
	UserModel getUser(String email);
	boolean updateUser(UserModel u);
	boolean deleteUser(String email);
}
