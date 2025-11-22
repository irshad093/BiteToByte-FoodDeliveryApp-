package com.b2b.dao;

import java.util.List;

import com.b2b.models.MenuModel;

public interface MenuDAO 
{
	List<MenuModel> getMenuOnRestId(int restaurantId);
	MenuModel getItemByMenuId(int itemId);
	boolean addMenuItem(MenuModel item);
}
