package com.b2b.models;

import java.util.HashMap;

public class Cart 
{
	public HashMap<Integer,CartItem> map = new HashMap<Integer,CartItem>();
	
	public void add(CartItem item)
	{
		int itemId = item.getItemId();
		if(map.containsKey(itemId))
		{
			CartItem existingItem = map.get(itemId);
			existingItem.setQuantity(existingItem.getQuantity()+item.getQuantity());
		}
		else
		{
			map.put(itemId, item);
		}
	}
	
	public void update(int itemId , int quaantity)
	{
		if(map.containsKey(itemId))
		{
			if(quaantity <=0)
			{
				map.remove(itemId);
			}
			else
			{
				map.get(itemId).setQuantity(quaantity);
				map.get(itemId).setSubTotal(map.get(itemId).getPrice()*map.get(itemId).getQuantity());
			}
		}
	}
	
	public void delete(int itemId)
	{
		map.remove(itemId);
	}
	
	public void clear()
	{
		map.clear();
	}
}














