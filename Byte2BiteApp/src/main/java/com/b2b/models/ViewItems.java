package com.b2b.models;

public class ViewItems 
{
	private String itemName;
	private int quantity;
	private double itemTotal;
	
	public ViewItems() {
		// TODO Auto-generated constructor stub
	}

	public ViewItems(String itemName, int quantity, double itemTotal) {
		super();
		this.itemName = itemName;
		this.quantity = quantity;
		this.itemTotal = itemTotal;
	}

	public String getItemName() {
		return itemName;
	}

	public void setItemName(String itemName) {
		this.itemName = itemName;
	}

	public int getQuantity() {
		return quantity;
	}

	public void setQuantity(int quantity) {
		this.quantity = quantity;
	}

	public double getItemTotal() {
		return itemTotal;
	}

	public void setItemTotal(double itemTotal) {
		this.itemTotal = itemTotal;
	}

	@Override
	public String toString() {
		return "ViewItems [itemName=" + itemName + ", quantity=" + quantity + ", itemTotal=" + itemTotal + "]";
	}
	
	
}
