package com.b2b.models;

public class AdminModel 
{
	private int admin_id;
	private String username;
	private String password;
	private String email;
	
	public AdminModel() {
		// TODO Auto-generated constructor stub
	}

	public AdminModel(int admin_id, String username, String password, String email) {
		super();
		this.admin_id = admin_id;
		this.username = username;
		this.password = password;
		this.email = email;
	}

	public int getAdmin_id() {
		return admin_id;
	}

	public void setAdmin_id(int admin_id) {
		this.admin_id = admin_id;
	}

	public String getUsername() {
		return username;
	}

	public void setUsername(String username) {
		this.username = username;
	}

	public String getPassword() {
		return password;
	}

	public void setPassword(String password) {
		this.password = password;
	}

	public String getEmail() {
		return email;
	}

	public void setEmail(String email) {
		this.email = email;
	}

	public AdminModel(String username, String password, String email) {
		super();
		this.username = username;
		this.password = password;
		this.email = email;
	}

	@Override
	public String toString() {
		return "AdminModel [admin_id=" + admin_id + ", username=" + username + ", password=" + password + ", email="
				+ email + "]";
	}
	
	
}
