package com.b2b.dao;

import com.b2b.models.AdminModel;

public interface AdminDAO 
{
	AdminModel getAdmin(String email);
	boolean addAdmin(AdminModel admin);
}
